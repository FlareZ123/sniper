#include <array>
#include <iostream>
#include <map>
#include <set>
using namespace std;
constexpr int q=17;
int p4(int x){x=x*x%q;return x*x%q;}
int main(){set<int> fourth;for(int a=0;a<q;a++)fourth.insert(p4(a));set<array<int,5>> lin;for(int a=0;a<q;a++)for(int b=0;b<q;b++){array<int,5> c{p4(a),4*a*a*a*b%q,6*a*a*b*b%q,4*a*b*b*b%q,p4(b)};lin.insert(c);}map<pair<int,bool>,int> counts;for(int z=0;z<1419857;z++){int n=z;array<int,5> c;for(int j=0;j<5;j++)c[j]=n%q,n/=q;int ok=0;for(int t=0;t<q;t++){int y=0;for(int j=4;j>=0;j--)y=(t*y+c[j])%q;ok+=fourth.count(y);}if(ok>=13){counts[{ok,lin.count(c)}]++;if(ok>=14&&!lin.count(c)){if(counts[{ok,false}]<15){cout<<"EX "<<ok<<":";for(int x:c)cout<<" "<<x;cout<<"\n";}}}}
for(auto [k,v]:counts)cout<<k.first<<" linear4="<<k.second<<" count="<<v<<"\n";
}
