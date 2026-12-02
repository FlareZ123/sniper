// Exact certificates; C++17. No optimization or floating point in replay.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t; using Weight=array<int,5>;
// weights: root(1),child(1),root(2),child(2),root(3),child(3),free.
struct Cert { vector<int> p; int t,u; int twin,triple; array<int,7> c; };
const vector<Cert> certs={
 {{1},0,0,0,0,{6,17,0,0,0,0,9}},
 {{1,1},0,0,0,0,{18,26,0,0,0,0,19}},
 {{2},0,0,0,0,{0,0,6,17,0,0,9}},
 {{1,1,1},0,0,0,0,{24,35,0,0,0,0,27}},
 {{1,2},0,0,0,0,{39,61,36,64,0,0,45}},
 {{3},0,0,0,0,{0,0,0,0,6,17,9}},
 {{1},1,0,83,0,{108,156,0,0,0,0,112}},
 {{1},0,1,0,1,{6,17,0,0,0,0,9}},
 {{1,1},1,0,55,0,{72,104,0,0,0,0,76}},
 {{2},1,0,15,0,{0,0,18,32,0,0,21}},
 {{1,1},0,1,0,1,{15,26,0,0,0,0,18}},
 {{2},0,1,0,1,{0,0,6,17,0,0,9}},
 {{1,1,1},1,0,12,0,{16,23,0,0,0,0,18}},
 {{1,2},1,0,10,0,{39,61,36,64,0,0,45}},
 {{3},1,0,11,0,{0,0,0,0,12,28,16}},
 {{1},2,0,2,0,{2,2,0,0,0,0,3}},
 {{1,1,1},0,1,0,1,{27,39,0,0,0,0,30}},
 {{1,2},0,1,0,3,{39,54,36,64,0,0,45}},
 {{3},0,1,0,1,{0,0,0,0,6,17,9}},
 {{1},1,1,2,1,{6,17,0,0,0,0,9}},
 {{1,1},2,0,55,0,{72,104,0,0,0,0,76}},
 {{2},2,0,15,0,{0,0,18,32,0,0,21}}
};
map<Mask,set<Weight>> tests; map<Mask,uint64_t> seen;
uint64_t families=0, checks=0; vector<int> seq;
void make_tests(const Cert& z){
 vector<Mask> C;vector<int> w;
 auto add=[&](Mask a,int b){assert(b>0);C.push_back(a);w.push_back(b);};
 for(int h:z.p){int i=C.size();add(Mask(1)<<i,z.c[2*h-2]);for(int j=0;j<h;++j){int k=C.size();add((Mask(1)<<i)|(Mask(1)<<k),z.c[2*h-1]);}}
 for(int b:{2,3})for(int j=0;j<(b==2?z.t:z.u);++j){Mask B=((Mask(1)<<b)-1)<<C.size();for(int k=0;k<b;++k)add(B,b==2?z.twin:z.triple);}
 for(int i=0;i<5;++i)add(Mask(1)<<C.size(),z.c[6]);
 int n=C.size(); assert(n<32);
 for(Mask T=0;T<(Mask(1)<<n);++T){if(__builtin_popcount(T)!=5)continue;
  array<int,5> a;int l=0;for(int j=0;j<n;++j)if(T>>j&1)a[l++]=j;
  Mask key=0;Weight wt;
  for(int j=0;j<5;++j){Mask core=C[a[j]],local=0;if((core&T)==core)for(int k=0;k<5;++k)if(core>>a[k]&1)local|=Mask(1)<<k;key|=local<<(5*j);wt[j]=w[a[j]];}
  tests[key].insert(wt);
 }
}
void inspect(Mask G){++families;int g=__builtin_popcount(G);array<int,5> C,F;C.fill(31);F.fill(0);
 for(Mask x=G;x;x&=x-1){int A=__builtin_ctz(x);for(int j=0;j<5;++j)if(A>>j&1){C[j]&=A;++F[j];}}
 Mask key=0;for(int j=0;j<5;++j){if(!F[j])C[j]=0;key|=Mask(C[j])<<(5*j);}
 auto it=tests.find(key);if(it==tests.end())return;++seen[key];
 for(const auto& wt:it->second){int value=0;for(int j=0;j<5;++j)value+=wt[j]*(g-2*F[j]);assert(value>=0);++checks;}
}
void visit(int p,Mask G,Mask forced){if(p==(int)seq.size()){assert((G&forced)==forced);inspect(G);return;}
 int A=seq[p];Mask bit=Mask(1)<<A;if(!(forced&bit))visit(p+1,G,forced);
 Mask more=forced|bit;for(Mask x=G;x;x&=x-1)more|=Mask(1)<<(A&__builtin_ctz(x));visit(p+1,G|bit,more);
}
int main(){
 set<vector<int>> pset={{1},{2},{1,1},{3},{1,2},{1,1,1}};
 set<vector<int>> required,actual;
 for(auto p:pset)for(int t=0;t<=3;++t)for(int u=0;u<=2;++u){int q=2*t+3*u;for(int h:p)q+=h;if(q<=6){auto k=p;k.push_back(0);k.push_back(t);k.push_back(u);required.insert(k);}}
 for(auto& c:certs){auto k=c.p;k.push_back(0);k.push_back(c.t);k.push_back(c.u);assert(actual.insert(k).second);make_tests(c);}
 assert(required==actual);
 for(int a=31;a>0;--a)seq.push_back(a);sort(seq.begin(),seq.end(),[](int a,int b){int x=__builtin_popcount((Mask)a),y=__builtin_popcount((Mask)b);return x!=y?x>y:a>b;});
 visit(0,1,1);
 assert(families==2747402);for(auto& [key,ws]:tests)assert(seen[key]>0);
 size_t weights=0;for(auto& [key,ws]:tests)weights+=ws.size();
 cout<<"PASS: "<<certs.size()<<" core structures; "<<tests.size()<<" local core patterns; "<<weights<<" weight-pattern pairs; "<<families<<" intersection-closed families; "<<checks<<" exact inequalities\n";
}
