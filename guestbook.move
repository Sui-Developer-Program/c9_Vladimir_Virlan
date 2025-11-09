module guestbook::guestbook;

use std::string::String;

public struct Message has store {
    content: String,
    sender: address,
}

public struct Guestbook has key {
    id: UID,
    nr_of_msg: u64,
    messages: vector<Message>,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        nr_of_msg: 0,
        messages: vector::empty<Message>(),
    };
    transfer::share_object(guestbook);
}


public fun add_msgs(guestbook: &mut Guestbook,message:Message)
{
    guestbook.nr_of_msg=guestbook.nr_of_msg+1;
    guestbook.messages.push_back(message);
}

public fun  create_msgs(content: String, ctx: &mut TxContext): Message
{
    Message{
        content,
        sender: ctx.sender(),
    }
}