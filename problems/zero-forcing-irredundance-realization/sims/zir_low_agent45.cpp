
// Agent45: reduced low-degree certificate, after analytic high/leaf/expanded reductions.
// Uses shortened marked legs and cap-two twin theorem, allowing one residual triple.
// No graph library or previous executable needed.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int lo(U x){return __builtin_ctzll(x);}
struct Graph {
 vector<U> a;
 int s=0,t=1; U core=3;
 int add(){assert(a.size()<63);a.push_back(0);return a.size()-1;}
 void edge(int x,int y){a[x]|=U(1)<<y;a[y]|=U(1)<<x;}
 int leg(int x,int l){while(l--){int y=add();edge(x,y);x=y;}return x;}
 U all()const{return (U(1)<<a.size())-1;}
 U cl(U c)const {
   for(;;){U d=c;
     for(U x=c;x;x&=x-1){U w=a[lo(x)]&~c;if(w&&!(w&(w-1)))d|=w;}
     if(d==c)return c;c=d;
   }
 }
 bool conn()const{
   U c=1;for(;;){U d=c;for(U x=c;x;x&=x-1)d|=a[lo(x)];if(d==c)return c==all();c=d;}
 }
 bool pair()const{
   U S=U(1)<<s,T=U(1)<<t;
   if((cl(S)&T)||(cl(T)&S)||cl(S|T)!=core||core==all())return false;
   for(U q=all()^core;q;q&=q-1){U v=q&-q;if(!(cl(S|v)&T)&&!(cl(T|v)&S))return false;}
   return true;
 }
 bool zsmall()const {
   int n=a.size();
   for(int i=0;i<n;++i){U x=U(1)<<i;if(cl(x)==all())return true;for(int j=i+1;j<n;++j)if(cl(x|(U(1)<<j))==all())return true;}
   return false;
 }
};
struct Result{int z=100,u=0,i=0;uint64_t visits=0;};
Result metric(const Graph&g){
 Result r;
 vector<vector<int>> blocks;
 map<int,vector<int>> leaf;
 for(int v=0;v<(int)g.a.size();++v){if(pc(g.a[v])==1)leaf[lo(g.a[v])].push_back(v);else blocks.push_back({v});}
 for(auto&kv:leaf)blocks.push_back(kv.second);
 sort(blocks.begin(),blocks.end(),[](auto&x,auto&y){return x.size()>y.size();});
 unordered_map<U,U> memo;
 auto cl=[&](U x){auto it=memo.find(x);if(it!=memo.end())return it->second;return memo[x]=g.cl(x);};
 auto ir=[&](U x){for(U q=x;q;q&=q-1){U v=q&-q;if(cl(x^v)&v)return false;}return true;};
 function<void(int,U)> go=[&](int j,U x){
   if(r.u>r.z)return;
   ++r.visits;
   if(!ir(x))return;
   r.i=max(r.i,pc(x));
   if(cl(x)==g.all()){r.z=min(r.z,pc(x));r.u=max(r.u,pc(x));return;}
   if(j==(int)blocks.size())return;
   U mask=0;for(int v:blocks[j])mask|=U(1)<<v;
   for(int k=blocks[j].size();k>=0;--k){go(j+1,x|mask);if(k)mask^=U(1)<<blocks[j][k-1];if(r.u>r.z)return;}
 };
 go(0,0);assert(r.z<100);return r;
}
struct Count{
 uint64_t base=0,conn=0,pair=0,z3=0,wf=0,gap1=0,extensions=0,certified=0,extwf=0,visits=0;
};
Graph build(Graph H,const vector<int>&l,int la,int lb){
 int n=H.a.size();H.s=H.leg(0,la);H.t=H.leg(1,lb);
 H.core=3;for(int v=n;v<(int)H.a.size();++v)H.core|=U(1)<<v;
 for(int i=0;i<n;++i)for(int j=0;j<l[i];++j)H.leg(i,1);
 return H;
}
void run(int cat){
 Count c;
 for(int a=0;a<=2;++a)for(int b=0;b+a<=2;++b)for(int d=0;d<=(cat==2?2-b:cat==3?3-b:2);++d){
   int r=a+b+d;if(!r||r>(cat==3?5:4))continue;
   vector<int> typ;
   typ.insert(typ.end(),a,1);typ.insert(typ.end(),d,2);typ.insert(typ.end(),b,3);
   vector<pair<int,int>> pairs;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)pairs.push_back({i,j});
   for(int mask=0;mask<(1<<(int)pairs.size());++mask){
     Graph H;for(int i=0;i<r+2;++i)H.add();
     for(int i=0;i<r;++i){if(typ[i]&1)H.edge(0,i+2);if(typ[i]&2)H.edge(1,i+2);}
     vector<int> dres(r),partner(r,-1),lim(r,3);
     for(int j=0;j<(int)pairs.size();++j)if(mask>>j&1){auto [x,y]=pairs[j];H.edge(x+2,y+2);++dres[x];++dres[y];partner[x]=y;partner[y]=x;}
     bool ok=true;
     if(cat>=3)for(int i=0;i<r;++i)if(typ[i]==2){
       if(dres[i]!=1){ok=false;break;}lim[i]=0;
       if(cat==4){int j=partner[i];if(!(typ[j]&1)||dres[j]!=1){ok=false;break;}lim[j]=0;}
     }
     if(!ok)continue;
     vector<int> leaves(r+2);leaves[0]=2-a-b;
     for(int k=0;k<=3;++k){
       int db=b+d+k;if(cat<4?db!=cat:db<4)continue;leaves[1]=k;
       function<void(int,int,int)> assign=[&](int i,int triple,int budget){
         if(triple>1||(triple&&budget>3))return;
         if(i<r){
           int start=max(0,2-pc(H.a[i+2]));
           for(int x=start;x<=lim[i];++x){leaves[i+2]=x;assign(i+1,triple+(x==3),budget+max(0,x-1));}
           return;
         }
         for(int la=0;la<=1;++la)for(int lb=0;lb<=1;++lb){
           // A positive marked leg, after shortening, cannot share its support with
           // two or more residual leaves (marked pair would contain a triple twin).
           if((la&&leaves[0]>=2)||(lb&&leaves[1]>=2))continue;
           ++c.base;
           Graph g=build(H,leaves,la,lb);
           if(!g.conn())continue;++c.conn;
           if(!g.pair())continue;++c.pair;
           if(g.zsmall())continue;++c.z3;
           Result R=metric(g);c.visits+=R.visits;
           if(R.z!=R.u)continue;
           ++c.wf;if(R.i==R.z+1)++c.gap1;
           assert(R.i<=R.z+1);
           // Analytically safe whenever shortening's gap plus the number
           // of lengthened legs is <=1. Test only potentially unsafe choices.
           for(int l=la;l<=(la?3:0);++l)for(int m=lb;m<=(lb?3:0);++m){
             if(l==la&&m==lb)continue;
             int add=(l>la)+(m>lb);
             if(R.i+add<=R.z+1){++c.certified;continue;}
             ++c.extensions;
             Graph h=build(H,leaves,l,m);
             assert(h.pair()&&!h.zsmall());
             Result T=metric(h);c.visits+=T.visits;
             if(T.z!=T.u)continue;
             assert(T.z==R.z);
             ++c.extwf;assert(T.i<=T.z+1);
           }
         }
       };
       assign(0,(k==3)+(leaves[0]==3),max(0,k-1)+max(0,leaves[0]-1));
     }
   }
 }
 cout<<"beta="<<cat<<" base="<<c.base<<" connected="<<c.conn<<" marked="<<c.pair<<" z>=3="<<c.z3
     <<" well_forced="<<c.wf<<" base_gap1="<<c.gap1<<" extensions_tested="<<c.extensions
     <<" extensions_analytic="<<c.certified<<" extensions_wf="<<c.extwf<<" visits="<<c.visits<<" PASS\n";
}
int main(){for(int c:{2,3,4})run(c);}
