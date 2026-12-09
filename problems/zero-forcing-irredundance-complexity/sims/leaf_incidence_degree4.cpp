// Exact regression for mixed one/two-leaf degree-four reduction.
// The only symmetry compression exchanges the two private leaves of a pair root.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
int pc(Mask x){return __builtin_popcountll(x);}
int lo(Mask x){return __builtin_ctzll(x);}
Mask bit(int i){return Mask(1)<<i;}
struct Graph{
 vector<Mask>a;
 int add(){a.push_back(0);assert(a.size()<64);return int(a.size())-1;}
 void edge(int x,int y){a[x]|=bit(y);a[y]|=bit(x);}
 Mask all()const{return bit(a.size())-1;}
 Mask cl(Mask c)const{
  for(;;){Mask d=c;for(Mask s=c;s;s&=s-1){Mask w=a[lo(s)]&~c;if(w&&!(w&(w-1)))d|=w;}
   if(d==c)return c;
   c=d;
  }
 }
 bool ir(Mask s)const{
  // If some initially blue vertex has all neighbors blue, deleting any
  // selected neighbor immediately makes it redundant.
  for(Mask q=s;q;q&=q-1){Mask adj=a[lo(q)];if(adj&&!(adj&~s))return false;}
  for(Mask q=s;q;q&=q-1){Mask b=q&-q;if(cl(s^b)&b)return false;}
  return true;
 }
};
struct Case{
 Graph g;vector<vector<Mask>> groups;vector<bool> pairgroup;
 vector<int> rem;int Zi,Ii;uint64_t assignments=0,upper_tests=0,forcing_tests=0;
 int maxir=-1,minzf=100,maxzf=-1;
 void addgroup(vector<Mask>v,bool p=false){groups.push_back(move(v));pairgroup.push_back(p);}
 void run(int i,Mask s,int size,bool baseline){
  if(i==int(groups.size())){
   ++assignments;
   bool upper=size>=Ii, forcing=baseline;
   if(!upper&&!forcing)return;
   if(upper)++upper_tests;
   if(forcing)++forcing_tests;
   if(!g.ir(s))return;
   maxir=max(maxir,size);
   assert(size<=Ii);
   if(g.cl(s)==g.all()){
    minzf=min(minzf,size);maxzf=max(maxzf,size);assert(size==Zi);
   }
   return;
  }
  // Each pair-root group orders its states as absent, root, one leaf, two leaves.
  // Two white twin leaves form a fort, so if neither is seeded a forcing set
  // is impossible. No other combinatorial bound from the proposed proof used.
  for(int j=0;j<int(groups[i].size());j++){
   Mask b=groups[i][j];bool f=baseline&&(!pairgroup[i]||j>=2);
   int k=size+pc(b);
   if(!f&&k+rem[i+1]<Ii)continue;
   run(i+1,s|b,k,f);
  }
 }
};
uint64_t total=0;
void check(string name,int n,const vector<pair<int,int>>&E,int ell){
 Case c;for(int i=0;i<n;i++)c.g.add();
 vector<Mask> adj(n);for(auto [x,y]:E){adj[x]|=bit(y);adj[y]|=bit(x);}
 int alpha=0;for(Mask s=0;s<bit(n);s++){bool ok=true;for(Mask q=s;q;q&=q-1)if(adj[lo(q)]&s){ok=false;break;}if(ok)alpha=max(alpha,pc(s));}
 // Every irredundant set contains at most one of a root and any of its
 // leaves. For a pair of twin leaves, a one-leaf choice is symmetric.
 for(auto [x,y]:E){
  vector<int>z;for(int j=0;j<ell;j++)z.push_back(c.g.add());
  int r=c.g.add(),lr=c.g.add();c.g.edge(r,lr);c.g.edge(r,x);c.g.edge(r,y);c.g.edge(r,z[0]);
  c.addgroup({0,bit(r),bit(lr)});
  for(int j=0;j<ell;j++){
   int p=c.g.add(),l1=c.g.add(),l2=c.g.add();c.g.edge(p,z[j]);c.g.edge(p,z[(j+1)%ell]);c.g.edge(p,l1);c.g.edge(p,l2);
   c.addgroup({0,bit(p),bit(l1),bit(l1)|bit(l2)},true);
  }
  for(int v:z)c.addgroup({0,bit(v)});
 }
 for(int i=0;i<n;i++)c.addgroup({0,bit(i)});
 c.Zi=n+2*ell*E.size();c.Ii=(2*ell+1)*E.size()+alpha;
 c.rem.assign(c.groups.size()+1,0);for(int i=int(c.groups.size())-1;i>=0;i--){int mx=0;for(Mask s:c.groups[i])mx=max(mx,pc(s));c.rem[i]=c.rem[i+1]+mx;}
 c.run(0,0,0,true);
 assert(c.minzf==c.Zi&&c.maxzf==c.Zi&&c.maxir==c.Ii);
 total+=c.assignments;
 cout<<name<<" ell="<<ell<<" order="<<c.g.a.size()<<" Z="<<c.minzf<<" upperZ="<<c.maxzf<<" ZIR="<<c.maxir<<" visited="<<c.assignments<<" upper_tests="<<c.upper_tests<<" forcing_tests="<<c.forcing_tests<<" PASS\n"<<flush;
}
int main(){
 check("isolates",2,{},2);
 for(int ell=2;ell<=5;ell++)check("K2",2,{{0,1}},ell);
 for(int ell=2;ell<=3;ell++)check("P3",3,{{0,1},{1,2}},ell);
 check("2K2",4,{{0,1},{2,3}},2);
 check("triangle",3,{{0,1},{1,2},{2,0}},2);
 check("P4",4,{{0,1},{1,2},{2,3}},2);
 check("claw",4,{{0,1},{0,2},{0,3}},2);
 cout<<"TOTAL visited="<<total<<" PASS\n";
}
