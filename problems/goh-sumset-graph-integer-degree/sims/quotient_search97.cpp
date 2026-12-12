// Exact C-first weighted-prime search. C contains 0 and 1 by affine normalization.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int p,c;
U full;
int pc(U x){return __builtin_popcountll(x);} int ct(U x){return __builtin_ctzll(x);}
U bit(int x){return U(1)<<x;}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&full:x;}
int inv[64];
struct Row{int b,s,T; char type; uint64_t pre=0,can=0,nodes=0,witness=0;};
vector<Row> rows;
U C, Cx[64], singleton[64]; int xs[64];
U affine(U A,int a,int d){U z=0;while(A){int x=ct(A); A&=A-1;z|=bit(((x-a+p)*d)%p);}return z;}
bool canonical(){for(U A=C;A;A&=A-1){int a=ct(A);for(U B=C^bit(a);B;B&=B-1){int b=ct(B);if(affine(C,a,inv[(b-a+p)%p])<C)return false;}}return true;}
bool valid(U S,int T){for(int i=0;i<c;i++){int x=xs[i],bad=pc(S&Cx[x]);int D=2*(c-bad)-!(S&bit((2*x)%p));if(D<T)return false;}return true;}
int degree(U S){int t=2*c;for(int i=0;i<c;i++){int x=xs[i];t=min(t,2*(c-pc(S&Cx[x]))-int(!(S&bit((2*x)%p))));}return t;}
U add(U B,U S,int x){return S|singleton[x]|rot(B,x);}
void dfs(Row &r,U B,U S,U P,int need){++r.nodes;if(pc(P)<need||pc(S)>r.s||!valid(S,r.T))return;
 if(!need){if(pc(S)==r.s){++r.witness;cout<<"WIT "<<r.b<<" "<<c<<" "<<r.s<<" "<<r.T<<" "<<B<<" "<<C<<" "<<S<<" "<<degree(S)<<"\n";}return;}
 // Every remaining B choice must be compatible with the current exact partial S.
 U Q=0; for(U q=P;q;q&=q-1){int x=ct(q);U V=add(B,S,x);if(pc(V)<=r.s&&valid(V,r.T))Q|=bit(x);}P=Q;
 if(pc(P)<need)return;
 while(P){int x=ct(P);P^=bit(x);dfs(r,B|bit(x),add(B,S,x),P,need-1);if(pc(P)<need)break;}
}
uint64_t masks=0,canMasks=0;
void check(U z){C=z;++masks;int j=0;for(U A=C;A;A&=A-1)xs[j++]=ct(A);
 // Translation masks, singleton B+A; only B outside C is legal.
 for(int x=0;x<p;x++){Cx[x]=rot(C,x);singleton[x]=Cx[x]|bit((2*x)%p);}
 U pools[128]{};bool computed[128]{};bool any=false;
 for(auto &r:rows){if(!computed[r.T]){U P=0;for(U Q=full^C;Q;Q&=Q-1){int x=ct(Q);if(valid(singleton[x],r.T))P|=bit(x);}pools[r.T]=P;computed[r.T]=true;}if(pc(pools[r.T])>=r.b){++r.pre;any=true;}}
 if(!any||!canonical())return;++canMasks;
 for(auto &r:rows)if(pc(pools[r.T])>=r.b){++r.can;dfs(r,0,0,pools[r.T],r.b);}
}
void gen(int i,int n,U z){if(!n){check(z);return;}for(int x=i;x<=p-n;x++)gen(x+1,n-1,z|bit(x));}
int main(int argc,char**argv){if(argc!=3)return 1;p=atoi(argv[1]);c=atoi(argv[2]);assert(p>=3&&p<64&&c>=2);full=bit(p)-1;for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1)inv[a]=b;
 int b,c0,s,T;char k;while(cin>>b>>c0>>s>>T>>k)if(c0==c)rows.push_back({b,s,T,k});if(rows.empty())return 0;
 gen(2,c-2,3);cerr<<"masks "<<masks<<" canonical "<<canMasks<<"\n";for(auto&r:rows)cout<<"ROW "<<r.b<<" "<<c<<" "<<r.s<<" "<<r.T<<" "<<r.pre<<" "<<r.can<<" "<<r.nodes<<" "<<r.witness<<"\n";
}
