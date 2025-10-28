// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BlockGallery
 * @dev A decentralized gallery for digital artworks.
 * Artists can upload metadata of their artworks, and collectors can like them.
 */
contract BlockGallery {
    struct Artwork {
        uint256 id;
        address artist;
        string title;
        string ipfsHash; // IPFS hash of the artwork
        uint256 likes;
    }

    uint256 public artworkCount;
    mapping(uint256 => Artwork) public artworks;
    mapping(uint256 => mapping(address => bool)) public likedByUser;

    event ArtworkUploaded(uint256 indexed id, address indexed artist, string title, string ipfsHash);
    event ArtworkLiked(uint256 indexed id, address indexed user);

    /**
     * @dev Upload a new artwork to the gallery.
     * @param _title Title of the artwork.
     * @param _ipfsHash IPFS hash storing the artwork’s file or metadata.
     */
    function uploadArtwork(string memory _title, string memory _ipfsHash) external {
        require(bytes(_title).length > 0, "Title required");
        require(bytes(_ipfsHash).length > 0, "IPFS hash required");

        artworkCount++;
        artworks[artworkCount] = Artwork(artworkCount, msg.sender, _title, _ipfsHash, 0);

        emit ArtworkUploaded(artworkCount, msg.sender, _title, _ipfsHash);
    }

    /**
     * @dev Like an artwork (each address can like once).
     * @param _id Artwork ID.
     */
    function likeArtwork(uint256 _id) external {
        require(_id > 0 && _id <= artworkCount, "Invalid artwork ID");
        require(!likedByUser[_id][msg.sender], "Already liked this artwork");

        likedByUser[_id][msg.sender] = true;
        artworks[_id].likes++;

        emit ArtworkLiked(_id, msg.sender);
    }

    /**
     * @dev Get details of a specific artwork.
     * @param _id Artwork ID.
     * @return Artwork struct containing details.
     */
    function getArtwork(uint256 _id) external view returns (Artwork memory) {
        require(_id > 0 && _id <= artworkCount, "Invalid artwork ID");
        return artworks[_id];
    }
}
