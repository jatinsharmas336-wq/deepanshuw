import Map "mo:core/Map";

module {
  type OldActor = { clientAccounts : Map.Map<Text, OldClientAccount> };
  type NewActor = { clientAccounts : Map.Map<Text, NewClientAccount> };

  type OldClientRole = {
    #client;
    #admin;
  };

  type OldClientAccount = {
    identifier : Text;
    email : ?Text;
    mobile : ?Text;
    password : Text;
    profile : {
      companyName : Text;
      gstNumber : Text;
      address : Text;
      mobile : Text;
    };
    isFirstLogin : Bool;
    activeSessionToken : ?Text;
    role : OldClientRole;
    createdAt : Int;
  };

  type NewClientRole = {
    #client;
    #admin;
  };

  type NewClientAccount = {
    identifier : Text;
    email : ?Text;
    mobile : ?Text;
    password : Text;
    profile : {
      companyName : Text;
      gstNumber : Text;
      address : Text;
      mobile : Text;
    };
    isFirstLogin : Bool;
    activeSessionToken : ?Text;
    role : NewClientRole;
    createdAt : Int;
  };

  public func run(old : OldActor) : NewActor {
    { clientAccounts = old.clientAccounts };
  };
};
