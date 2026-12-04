// Exact opposite-half-lattice dense-anchor certificate, Agent43.
// g++ -std=c++17 -O3 dense_half.cpp -o dense_half
// Usage: dense_half t [minN maxN [shard stride]]. Verified t=11,12.
// Palette bits for anchor sums are absolute; candidate sum bits start at 2*lo+1.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;using V=__uint128_t;
int t,N,k,s,lo,hi,L,R,NN; U lefts,rights,ins,all;V anchor;
int pc(U x){return __builtin_popcountll(x);}int pcv(V x){return pc(U(x))+pc(U(x>>64));}
int first(U x){return __builtin_ctzll(x);}int last(U x){return 63-__builtin_clzll(x);}U bit(int x){return U(1)<<x;}
// Equal minimum palettes of disjoint m-sets are impossible for m>=3.
int minsum(int a,int b){int m=max(a,b),n=min(a,b);int ans=max(0,2*m-3);if(m==n&&m>=3)ans=max(ans,m+n-2);return ans;}
struct C{U v;V p;int l,r;};
vector<C> cand; bool pairgood[32][32][32][32];bool profile[32][32]; uint32_t rows[32];
long long nodes,totnodes,totcand,totpairs,paletteCount;set<U> pats;long long nc;
// Normalize A: min 0, max N-1, gcd 1. Exterior charge forces excess <=3.
void goA(int i,int rem,U vertices,U sums){
 if(!rem){ U S=sums;for(U v=vertices;v;v&=v-1)S|=1ull<<(first(v)+N-1);if(pc(S)>=t+N-3&&pc(S)<=3*t-5 && pc(S)<=t+N) {int d=N-1;for(U v=vertices;v;v&=v-1)d=gcd(d,first(v));if(d==1){nc++;pats.insert(S);}}return;}
 if(i+rem>N-1)return;
 for(int j=i;j<=N-1-rem;j++){U S=sums|(vertices<<j); if(pc(S)>3*t-5)continue;goA(j+1,rem-1,vertices|bit(j),S);}
}
void prep(U P){
 s=3*t-5-pc(P);int a=first(P),b=last(P);
 // Radius times 4 from the proved label bound; index x denotes x+1/2.
 int rad4=s==t-2?5*(b-a):max(2*(b-a),3*(b-a)-4*t+10+4*s);int num=a+b-rad4-2;lo=num>=0?(num+3)/4:num/4;
 num=a+b+rad4-2;hi=num>=0?num/4:(num-3)/4;
 NN=hi-lo+1; if(NN<=0||NN>64||2*NN-1>128){cerr<<"Too wide\n";exit(4);}all=NN==64?~0ull:(bit(NN)-1);lefts=rights=ins=0;for(int i=0;i<NN;i++){int x=i+lo;if(x<0)lefts|=bit(i);else if(x>=N-1)rights|=bit(i);else ins|=bit(i);}L=pc(lefts);R=pc(rights);anchor=0;for(U p=P;p;p&=p-1){int i=first(p)-(2*lo+1);if(i>=0&&i<2*NN-1)anchor|=V(1)<<i;}
 memset(pairgood,0,sizeof(pairgood));memset(profile,0,sizeof(profile));memset(rows,0,sizeof(rows));
 // Necessary left/right exterior population profiles for both cliques.
 for(int l=0;l<=t;l++)for(int r=0;l+r<=t;r++)for(int ll=0;ll<=t;ll++)for(int rr=0;ll+rr<=t;rr++){
  if(l+ll>L||r+rr>R||2*t-l-r-ll-rr>pc(ins)||minsum(l,ll)+minsum(r,rr)>s)continue;
  if(t-l-r>pc(ins)||t-ll-rr>pc(ins))continue;
  pairgood[l][r][ll][rr]=true;profile[l][r]=true;rows[l]|=uint32_t(1)<<r;
 }
}
// A partial candidate must extend to a surviving exterior population profile.
bool feas(int l,int r,int in,int al,int ar,int ai){
 int ml=min(t,l+al);for(int x=l;x<=ml;x++){int u=max(r,t-in-ai-x),v=min(r+ar,t-in-x);if(u<=v&&v>=0&&u<=t){u=max(0,u);v=min(t,v);if(u<=v&&(rows[x]&((uint32_t(2)<<v)-(uint32_t(1)<<u))))return true;}}return false;
}
void goB(U v,V p,U avail,int n,int l,int r){
 ++nodes;
 int rem=t-n;
 if(!rem){if(profile[l][r])cand.push_back({v,p,l,r});return;}
 if(pc(avail)<rem)return;
 if(!feas(l,r,n-l-r,pc(avail&lefts),pc(avail&rights),pc(avail&ins)))return;
 // Adding a vertex x creates exactly the sums represented by v << x.
 U f=avail;
 for(U w=avail;w;w&=w-1){int x=first(w);V pp=p|((V(v)<<x)&~anchor);if(pcv(pp)>s)f&=~bit(x);}
 avail=f;if(pc(avail)<rem)return;
 for(U w=avail;pc(w)>=rem;w&=w-1){int x=first(w);U b=bit(x);V pp=p|((V(v)<<x)&~anchor);goB(v|b,pp,w^b,n+1,l+bool(b&lefts),r+bool(b&rights));}
}
void show(U x){for(;x;x&=x-1)cout<<first(x)+lo<<" ";cout<<"\n";}
bool solve(U P){prep(P);cand.clear();nodes=0;goB(0,0,all,0,0,0);totnodes+=nodes;totcand+=cand.size();
 // Sort by extra-color count; every unordered candidate pair is tested.
 sort(cand.begin(),cand.end(),[](C a,C b){return pcv(a.p)<pcv(b.p);});
 vector<int> groups[32][32];for(int i=0;i<(int)cand.size();i++)groups[cand[i].l][cand[i].r].push_back(i);
 for(int i=0;i<(int)cand.size();i++){const C&a=cand[i];for(int l=0;l<=t;l++)for(int r=0;r+l<=t;r++)if(pairgood[a.l][a.r][l][r])for(int j:groups[l][r])if(j>i){const C&b=cand[j];++totpairs;if(!(a.v&b.v)&&pcv(a.p|b.p)<=s){cout<<"WITNESS N="<<N<<" P="<<P<<"\n";show(a.v);show(b.v);return true;}}}
 return false;
}
int main(int argc,char**argv){
 t=argc>1?atoi(argv[1]):11;int minN=argc>2?atoi(argv[2]):t,maxN=argc>3?atoi(argv[3]):2*t-2,shard=argc>4?atoi(argv[4]):0,stride=argc>5?atoi(argv[5]):1;
 if(t<11||t>14||minN<t||maxN>2*t-2||minN>maxN||stride<=0||shard<0||shard>=stride){cerr<<"Bad arguments\n";return 3;}
 for(N=minN;N<=maxN;N++){k=2*t-N;pats.clear();nc=0;goA(1,t-2,1,0);totnodes=totcand=totpairs=paletteCount=0;int id=0;for(U P:pats){if(id++%stride!=shard)continue;++paletteCount;if(solve(P))return 2;}cout<<"N "<<N<<" anchors "<<nc<<" pal "<<paletteCount<<"/"<<pats.size()<<" nodes "<<totnodes<<" candidates "<<totcand<<" pairs "<<totpairs<<" PASS"<<endl;}
}
