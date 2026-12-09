# Exact ATLAS/GAP character-table centralizer census of sporadic almost simple
# groups and the Tits group. Each table column is one conjugacy class.
if LoadPackage("ctbllib") = fail then Error("ctbllib unavailable"); fi;
Print("GAP ",GAPInfo.Version," CTblLib ",PackageInfo("ctbllib")[1].Version,"\n");
names := ["M11","M12","M22","M23","M24","J1","J2","J3","J4","HS","McL",
          "He","Ru","Suz","ON","Co1","Co2","Co3","Fi22","Fi23","F3+","HN",
          "Ly","Th","B","M","M12.2","M22.2","J2.2","J3.2","HS.2","McL.2",
          "He.2","Suz.2","ON.2","Fi22.2","F3+.2","HN.2","2F4(2)'","2F4(2)'.2"];;
spor := AllCharacterTableNames(IsSporadicSimple,true,IsDuplicateTable,false);;
auto := AllCharacterTableNames(IsSporadicSimple,true,IsDuplicateTable,false,
                              OfThose,AutomorphismGroup);;
if Set(names{[1..26]}) <> Set(spor) or
   Set(names{[27..38]}) <> Difference(Set(auto),Set(spor)) then
    Error("unexpected library list of sporadic automorphism groups");
fi;
for n in names do
    t := CharacterTable(n);;
    if t = fail then Error("missing table ",n); fi;
    c := SizesCentralizers(t);; o := OrdersClassRepresentatives(t);; sz := Size(t);;
    if Length(c) <> Length(o) or c[1] <> sz or
       not ForAll(c,x -> IsInt(sz/x)) or
       Sum(List(c,x -> sz/x)) <> sz then Error("table inconsistency ",n); fi;
    d := Gcd(c);;
    Print(n,"|",sz,"|",Length(c),"|D=",d,"|",JoinStringsWithSeparator(List(c,String),","),"\n");
od;
Print("PASS ",Length(names)," complete tables\n");
QUIT_GAP(0);
