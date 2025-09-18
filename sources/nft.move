module nft::nft{
   use std::string;
   use sui::event;
   use sui::url::{Self, Url};

    public struct MyNFT has key, store {
        id: UID,
        name: string::String,
        description: string::String,
        image: Url,
    }
    public struct MintNFTEvent has copy, drop {
        id: ID,
        name: string::String,
        creator: address,
    }

    public fun mint_nft(
     name: vector<u8>,
     description: vector<u8>, 
     image: vector<u8>,
     ctx:&mut TxContext,
     ) {
        let sender = ctx.sender();
        let nft=MyNFT{
            id:object::new(ctx),
            name:string::utf8(name),
            description:string::utf8(description),
            image:url::new_unsafe_from_bytes(image),
        };
        event::emit(MintNFTEvent{
            id: object::id(&nft),
            name:nft.name,
            creator:sender,
        });
        transfer::public_transfer(nft,sender);
    }
}