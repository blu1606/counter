module counter::counter;

public struct Counter has key, store {
    id: UID,
    value: u64
}

entry fun create(ctx: &mut TxContext) {
    let counter = Counter {
        id: object::new(ctx),
        value: 0
    };
    transfer::public_transfer(counter, tx_context::sender(ctx)); //owned object
}

entry fun increment(counter: &mut Counter) {
    counter.value = counter.value + 1;
}

entry fun reset(counter: &mut Counter) {
    counter.value = 0; 
}

// 0xf8083d246c33298d0fe7ba71fb6605eda77385c0113411a331cc94c5bbfa71ce

// sui client call \
//   --package <PACKAGE_ID> \
//   --module <MODULE_NAME> \
//   --function <FUNCTION_NAME> \
//   --args <ARG1> <ARG2> ... \
//   --gas-budget 10000000

sui client call `
  --package 0xf8083d246c33298d0fe7ba71fb6605eda77385c0113411a331cc94c5bbfa71ce `
  --module counter `
  --function create `
  --gas-budget 10000000

sui client call --package 0xf8083d246c33298d0fe7ba71fb6605eda77385c0113411a331cc94c5bbfa71ce --module counter  --function reset  --args 0x76761eedc155f7b36b85071ee0157c38089374d3ea5f4fe03af6ea225cbd78fd   --gas-budget 10000000


