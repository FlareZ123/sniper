// Residual d=7, common three-point prerequisite ideal: exact small fibers.
// All scores in the trace lemma are scaled by 3 (trace coefficient 16/3).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using W=uint64_t;
int pc(unsigned x){return __builtin_popcount(x);}
int sb(W x){assert(x);return __builtin_ctzll(x);}
struct Minimum{
 int co[64],best;uint64_t nodes=0;vector<int> neg;
 void go(size_t i,W F,int score,int rem){
  ++nodes;if(score+rem>=best)return;
  if(i==neg.size()){assert(rem==0);best=score;return;}
  int x=neg[i],c=co[x];W bit=1ULL<<x;
  if(F&bit){go(i+1,F,score,rem);return;}
  W add=bit;for(W m=F;m;m&=m-1)add|=1ULL<<(x&sb(m));add&=~F;
  int change=0,del=0;for(W m=add;m;m&=m-1){int y=sb(m);change+=co[y];if(co[y]<0)del+=co[y];}
  go(i+1,F|add,score+change,rem-del);go(i+1,F,score,rem-c);
 }
 int solve(int n,int k){int rem=0;for(int x=0;x<(1<<n);x++){co[x]=k-2*pc(x);if(co[x]<0){neg.push_back(x);rem+=co[x];}}reverse(neg.begin(),neg.end());best=0;go(0,0,0,rem);return best;}
};
bool closed(int F){for(int i=0;i<8;i++)if(F>>i&1)for(int j=0;j<i;j++)if((F>>j&1)&&!(F>>(i&j)&1))return false;return true;}
int score(int F,int k){int z=0;for(int x=0;x<8;x++)if(F>>x&1)z+=k-2*pc(x);return z;}
int main(){
 uint64_t nodes=0;
 for(int n=4;n<=6;n++)for(int k:{n-1,n}){
  Minimum m;int v=m.solve(n,k);nodes+=m.nodes;int expected=-(1<<(n-(k==n)));
  assert(v==expected);cout<<"arbitrary fiber n="<<n<<" k="<<k<<" minimum="<<v<<" nodes="<<m.nodes<<"\n";
 }
 vector<int> fam;for(int F=0;F<256;F++)if(closed(F))fam.push_back(F);assert(fam.size()==122);
 // Each (a,L) is the number of distinct nonempty cores and the number of
 // allowed subsets of a three-label prerequisite ideal.
 set<pair<int,int>> types;
 for(int a=1;a<8;a+=2)for(int b=2;b<8;b++)if(b&2)for(int c=4;c<8;c++){
  int C[3]={a,b,c};bool ok=true;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)if((C[i]>>j&1)&&(C[j]&~C[i]))ok=false;
  if(!ok)continue;int L=0;for(int S=0;S<8;S++){bool good=true;for(int i=0;i<3;i++)if((S>>i&1)&&(C[i]&~S))good=false;L+=good;}
  types.insert({int(set<int>{a,b,c}.size()),L});
 }
 assert((types==set<pair<int,int>>{{1,2},{2,3},{2,4},{3,4},{3,5},{3,6},{3,8}}));
 struct Pair{int permit,cat,s;};vector<Pair> pairs;
 for(int H:fam)for(int E:fam){
  bool ok=true;for(int x=0;x<8;x++)if(H>>x&1)for(int y=0;y<8;y++)if((E>>y&1)&&!(H>>(x&y)&1))ok=false;
  if(!ok)continue;int permit=0;
  for(int z=0;z<8;z++){bool good=true;for(int x=0;x<8;x++)if(((H|E)>>x&1)&&!(H>>(x&z)&1))good=false;if(good)permit|=1<<z;}
  constexpr int singles=1|2|4|16;int cat=((H&singles)==singles&&(E&1)?1:0)|(H&1?2:0);
  pairs.push_back({permit,cat,3*(score(H,4)+score(E,2))+16*pc(H)});
 }
 assert(pairs.size()==4960);
 vector<int> mins(types.size(),1000000);int children=0;
 for(int C:fam)if(C&1){
  ++children;array<int,3> m={1000000,1000000,1000000};
  for(auto p:pairs)if(!(C&~p.permit)){if(p.cat&1)m[0]=min(m[0],p.s);if(p.cat&2)m[1]=min(m[1],p.s);m[2]=min(m[2],p.s);}
  int k=0;for(auto [a,L]:types){assert(m[0]<1000000&&m[1]<1000000&&m[2]<1000000);int z=m[0]+a*m[1]+(L-a-1)*m[2]-16*pc(C);mins[k]=min(mins[k],z);++k;}
 }
 assert(children==90);int k=0;
 for(auto [a,L]:types){int z=mins[k++];assert(z==28*(a-1));cout<<"active trace a="<<a<<" L="<<L<<" minimum="<<z<<"\n";}
 // Inactive child trace, added point outside Q. Here q=0,1,2 visible Q
 // points; a counts active distinct cores, and L counts allowed Q subsets.
 vector<vector<pair<int,int>>> partial={{{0,1}},{{0,1},{1,2}},{{0,1},{1,2},{2,3},{2,4}}};
 for(int q=0;q<3;q++)for(auto [a,L]:partial[q]){int n=6-q,f=n+1;int z=(3*f+16)*(1+a+n)-6*n-3*L*(1<<n);assert(z>=0);cout<<"inactive free q="<<q<<" a="<<a<<" L="<<L<<" lower="<<z<<"\n";}
 // Inactive child trace, added point in Q. Drop all mandatory Q cores in H
 // for a valid weaker bound. Only q=1 permits a negative H coefficient.
 for(int q=1;q<=3;q++){int n=7-q;int z=(3*n+16)*(1+n)-6*n+(q==1?-2:0)-3*(1<<(q-1))*(1<<(n-1));assert(z>=0);cout<<"inactive Q q="<<q<<" lower="<<z<<"\n";}
 // The mixed lower bounds use mandatory cores and all optional negative sets.
 // The only negative crude bounds are three exceptional configurations,
 // for which the proof supplies an explicit forced positive intersection.
 auto choose=[](int n,int k){int r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;};
 int exceptions=0;
 for(int t=1;t<=7;t++)for(int q=0;q<=min(2,7-t);q++)for(auto [a,L]:partial[q]){
  int f=7-q-t,k=7-q;int z=(1+a+f)*k-2*f;
  for(int i=0;i<=f;i++)z+=L*choose(f,i)*min(0,k-2*i);
  if(z<0){++exceptions;assert(z==-1&&t==1&&((q==0&&a==0&&L==1)||(q==2&&a==2&&L==4)));}
 }
 for(int t=1;t<=4;t++)for(auto [a,L]:types){int z=4*a-(t==1?2*(L-1):0);if(z<0){++exceptions;assert(t==1&&a==3&&L==8&&z==-2);}}
 assert(exceptions==3);
 for(int t=2;t<=4;t++)for(int a=1;a<=3;a++){int z=t*(a+3);for(int i=0;i<=t;i++)z+=(1<<(4-t))*choose(t,i)*min(0,t-2*i);assert(z>=0);}
 cout<<"PASS 6 arbitrary fiber minima, "<<children<<" child fibers, "<<types.size()<<" core types, 3 explicit mixed repairs; recursion nodes="<<nodes<<"\n";
}
