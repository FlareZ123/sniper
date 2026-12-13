#include <bits/stdc++.h>
using namespace std;using U=unsigned __int128;constexpr int p=PVAL;static_assert(3<=p && p<128);
#ifndef INCLUSIVE
#define INCLUSIVE 0
#endif
constexpr U ALL=(U(1)<<p)-1;
int b,c,s,d,supp,mr,runlim,idx; U C;U addS[p],compat[p],cmask[p];int inv[p];long long cnodes=0,cleaves=0,ccanon=0,bnodes=0,bleaves=0,solutions=0;set<pair<U,U>> answers;
inline int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}inline int low(U x){uint64_t l=(uint64_t)x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}inline U bit(int x){return U(1)<<x;}inline U rot(U x,int n){n%=p;if(n<0)n+=p;return n?((x<<n)|(x>>(p-n)))&ALL:x;}
inline U take(U& x){U l=x&-x;x-=l;return l;}
U diffadd(U D,U X,int j){for(U a=X;a;){int i=low(take(a));D|=bit(j-i)|bit(p-(j-i));}return D;}
U transform(U X,int m,int t){U Y=0;for(;X;){int x=low(take(X));Y|=bit((m*x+t)%p);}return Y;}
U canonical(U X){U ans=~U(0);for(int z=1;z<p;z++)if(pc(X&rot(X,z))>=mr){int m=inv[z];U Y=transform(X,m,0);for(U q=Y&~rot(Y,1);q;){int i=low(take(q));ans=min(ans,rot(Y,-i));}}return ans;}
bool good(U S){for(U v=C;v;){int x=low(take(v));if(pc(cmask[x]&S)>c-1+INCLUSIVE-d)return false;}return true;}
U core(U V,int n){bool ch=true;while(ch){ch=false;for(U q=V;q;){int x=low(take(q));if(pc(V&compat[x])<n-1){V^=bit(x);ch=true;}}}return V;}
int colors(U V){int nc=0;while(V){nc++;U avail=V;while(avail){int v=low(take(avail));V^=bit(v);avail&=~compat[v];}}return nc;}
void print(U X){cout<<'{';bool first=true;for(;X;){if(!first)cout<<',';first=false;cout<<low(take(X));}cout<<'}';}
void record(U B,U S){if(pc(S)!=s)return;solutions++;auto key=make_pair(B,C);if(answers.insert(key).second){cout<<"WITNESS "<<idx<<" B=";print(B);cout<<" C=";print(C);cout<<" S=";print(S);cout<<endl;}}
void bsearch(U B,U S,U V,int left){bnodes++;if(!left){bleaves++;record(B,S);return;}if(pc(V)<left)return;if(left>=3){V=core(V,left);if(pc(V)<left||colors(V)<left)return;}
 // Every remaining B point contributes its C translate and its own diagonal.
 // Forward-check against the actual mandatory sumset, not just pair tests.
 U W=0;for(U q=V;q;){int x=low(take(q));U N=S|addS[x]|rot(B,x);if(pc(N)<=s&&good(N))W|=bit(x);}V=W;
 if(pc(V)<left)return;
 while(pc(V)>=left){int x=low(take(V));U N=S|addS[x]|rot(B,x);bsearch(B|bit(x),N,V&compat[x],left-1);}
}
void testC(U X){cleaves++;if(canonical(X)!=X)return;ccanon++;C=X;
 for(U v=C;v;){int x=low(take(v));cmask[x]=INCLUSIVE?rot(C,x):(rot(C,x)&~bit((2*x)%p));}
 U V=0;for(int x=0;x<p;x++)if(!(C&bit(x))){addS[x]=rot(C,x)|bit((2*x)%p);if(pc(addS[x])<=s&&good(addS[x]))V|=bit(x);}
 if(pc(V)<b)return;
 fill(compat,compat+p,0);
 for(U q=V;q;){int x=low(take(q));for(U r=q;r;){int y=low(take(r));U S=addS[x]|addS[y]|bit((x+y)%p);if(pc(S)<=s&&good(S)){compat[x]|=bit(y);compat[y]|=bit(x);}}}
 V=core(V,b);if(pc(V)<b||colors(V)<b)return;bsearch(0,0,V,b);
}
void csearch(U X,U D,int last,int left,int runs){cnodes++;if(!left){testC(X);return;}for(int j=last+1;j<=p-1-left;j++){int nr=runs+(j!=last+1);if(nr>runlim)break;U E=diffadd(D,X,j);if(pc(E)>supp)continue;csearch(X|bit(j),E,j,left-1,nr);}}
int main(int argc,char**argv){for(int x=1;x<p;x++)for(int y=1;y<p;y++)if(x*y%p==1)inv[x]=y;while(cin>>idx>>b>>c>>s>>d>>supp>>mr){runlim=c-mr;cnodes=cleaves=ccanon=bnodes=bleaves=solutions=0;answers.clear();auto start=chrono::steady_clock::now();csearch(1,1,0,c-1,1);cout<<"DONE "<<idx<<" "<<b<<" "<<c<<" "<<s<<" "<<d<<" "<<supp<<" "<<mr<<" cnodes="<<cnodes<<" cleaves="<<cleaves<<" canonical="<<ccanon<<" bnodes="<<bnodes<<" bleaves="<<bleaves<<" solutions="<<solutions<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
