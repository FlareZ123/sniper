#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
struct T{U one=0,two=0;void add(U p,U n){U z=~(one|two);U a=(z&p)|(one&~(p|n))|(two&n),b=(z&n)|(two&~(p|n))|(one&p);one=a;two=b;} // generic version unused below
void inc(U p){U z=~(one|two);U a=(z&p)|(two&~p),b=(z&~p)|(one&p);one=a;two=b;}};
U chr(int m){U a=0;for(int x=0;x<64;x++)if(!(popcount(unsigned(x&m))&1))a|=1ULL<<x;return a;}
int main(){array<U,15> cs{};int j=0;for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)cs[j++]=chr((1<<a)|(1<<b));for(int h=0;h<=6;h++){T init;for(int a=0;a<h;a++)init.inc(chr(1<<a));array<int,15> q{};array<long long,65> count{};auto rec=[&](auto&&self,int i,T t)->void{if(i==15){int w=popcount(t.one|t.two);count[w]++;if(w>=20&&w<=23){cout<<h<<' '<<hex<<t.one<<' '<<t.two<<dec<<'\n';}return;}self(self,i+1,t);t.inc(cs[i]);self(self,i+1,t);t.inc(cs[i]);self(self,i+1,t);};rec(rec,0,init);cerr<<"h="<<h;for(int w=0;w<=64;w++)if(count[w])cerr<<' '<<w<<':'<<count[w];cerr<<'\n';}}
