// Exact finite closure of (b,c,s,T)=(10,15,40,22), under the two
// independently checked histogram bounds |C-C|<=31, max r_C(v)>=12.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int p=61,b=10,c=15,s=40,T=22,u=p-s,t=11,g=4;
constexpr U F=(U(1)<<p)-1;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&F:x;}
U neg(U a){U r=0;while(a){int x=low(a);a&=a-1;r|=bit((p-x)%p);}return r;}
U sum(U a,U z){U r=0;while(z){int x=low(z);z&=z-1;r|=rot(a,x);}return r;}
U scale(U A,int d){U z=0;while(A){int x=low(A);A&=A-1;z|=bit(x*d%p);}return z;}
U hullcanon(U C){
 // Canonical among all affine images that lie in [0,16] and contain 0.
 U best=0;
 for(int d=1;d<p;++d){U Z=scale(C,d);for(U q=Z;q;q&=q-1){int x=low(q);U W=rot(Z,(p-x)%p);if(W<bit(17)&&(!best||W<best))best=W;}}
 return best;
}
vector<U> Cc;
U generated=0,small=0,uniqueDiff=0,noHull=0;
void inspect(U C){
 ++generated;assert(pc(C)==c&&pc(C&rot(C,1))>=12);
 if(pc(sum(C,neg(C)))>31)return;
 ++small;
 bool has=false;for(int d=1;d<p;++d)if(pc(C&rot(C,d))==1){has=true;break;}
 uniqueDiff+=has;
 U W=hullcanon(C);if(!W){++noHull;cout<<"NOHULL "<<C<<endl;return;}Cc.push_back(W);
}
// Alternate positive runs and gaps, starting with a C run at position 0.
void gen(int k,int cc,int gg,int pos,U C){
 if(k==0){assert(cc==0&&gg==0&&pos==p);inspect(C);return;}
 for(int l=1;l<=cc-k+1;++l){
  if(k==1&&l!=cc)continue;
  U W=C|((bit(l)-1)<<pos);
  for(int h=1;h<=gg-k+1;++h){if(k==1&&h!=gg)continue;gen(k-1,cc-l,gg-h,pos+l+h,W);}
 }
}
U uu=0,degreePass=0,poolPass=0,corePass=0,cliqueNodes=0,witnesses=0;
U C,U0,Adj[p];
int greedy(U P){int n=0;while(P){++n;U Q=P;while(Q){int x=low(Q);P^=bit(x);Q&=~(Adj[x]|bit(x));}}return n;}
void bdfs(U B,U P,int need){
 ++cliqueNodes;
 if(!need){++witnesses;cout<<"CANDIDATE "<<B<<' '<<C<<' '<<U0<<' '<<pc(sum(B,B|C))<<endl;return;}
 if(pc(P)<need||greedy(P)<need)return;
 while(P){int x=low(P);P^=bit(x);bdfs(B|bit(x),P&Adj[x],need-1);if(pc(P)<need)return;}
}
void checkU(U V){
 ++uu;assert(pc(V)==u);
 // Exact weighted degree check on C (even threshold T requires bad
 // diagonal if exactly t good partners).
 for(U q=C;q;q&=q-1){int x=low(q);if(2*pc(rot(C,x)&V)-int((V&bit(2*x%p))!=0)<T)return;}
 ++degreePass;
 U P=F&~(C|sum(V,neg(C)));
 for(U q=P;q;q&=q-1){int x=low(q);if(V&bit(2*x%p))P^=bit(x);}
 if(pc(P)<b)return;
 ++poolPass;
 U NV=neg(V); // x+y in V iff y in V-x.
 for(U q=P;q;q&=q-1){int x=low(q);Adj[x]=P&~(rot(V,(p-x)%p)|bit(x));}
 while(true){U Q=P;for(U q=Q;q;q&=q-1){int x=low(q);if(pc(Adj[x]&P)<b-1)P^=bit(x);}if(pc(P)<b)return;if(P==Q)break;}
 if(greedy(P)<b)return;
 ++corePass;U0=V;bdfs(0,P,b);
}
int main(){
 for(int k=1;k<=3;++k)gen(k,c,p-c,0,0);
 sort(Cc.begin(),Cc.end());Cc.erase(unique(Cc.begin(),Cc.end()),Cc.end());
 cout<<"CENSUS generated="<<generated<<" small="<<small<<" uniqueDiff="<<uniqueDiff<<" noHull="<<noHull<<" affine="<<Cc.size()<<endl;
 assert(noHull==0);
 for(U A:Cc){
  C=A;assert(C&1);int L=63-__builtin_clzll(C);assert(L<=16);
  U W1=C,W2=rot(C,L),shared=bit(L);assert((W1&W2)==shared);
  // U must equal the union of the two endpoint good-label sets of size t.
  // Both diagonals 0 and 2L forbidden because T=2t. L is good. Omit
  // three additional labels among each of the 13 remaining candidates.
  U Q1=W1&~(shared|1),Q2=W2&~(shared|bit(2*L));assert(pc(Q1)==13&&pc(Q2)==13);
  vector<U> v1,v2;
  for(U q=Q1;q;q&=q-1)for(U r=q&(q-1);r;r&=r-1)for(U z=r&(r-1);z;z&=z-1)v1.push_back(Q1&~(bit(low(q))|bit(low(r))|bit(low(z))));
  for(U q=Q2;q;q&=q-1)for(U r=q&(q-1);r;r&=r-1)for(U z=r&(r-1);z;z&=z-1)v2.push_back(Q2&~(bit(low(q))|bit(low(r))|bit(low(z))));
  assert(v1.size()==286&&v2.size()==286);
  U start=uu;for(U X:v1)for(U Y:v2)checkU(X|Y|shared);
  assert(uu-start==286*286);
 }
 cout<<"U="<<uu<<" degree="<<degreePass<<" pool="<<poolPass<<" core="<<corePass<<" cliqueNodes="<<cliqueNodes<<" witnesses="<<witnesses<<endl;
 return witnesses?1:0;
}
