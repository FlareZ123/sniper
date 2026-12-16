#include <bits/stdc++.h>
using namespace std; using M=uint16_t;
const M I=33825,A=4698,C=10141;
int rk[65536],km[65536],lm[65536];uint8_t acts[65536][16];M invs[65536];vector<M> GL,D,RS;array<M,16> db{};int dimD;
M act(M m,int x){return acts[m][x];}
M mul(M a,M b){M z=0;for(int j=0;j<4;j++)z|=act(a,(b>>(4*j))&15)<<(4*j);return z;}
M tr(M m){M n=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1)n|=1<<(4*j+i);return n;}
void init(){for(int m=0;m<65536;m++){int im=1,ker=0;for(int p=1;p<16;p++){int j=__builtin_ctz(p);acts[m][p]=acts[m][p^(1<<j)]^((m>>(4*j))&15);im|=1<<acts[m][p];if(!acts[m][p])ker|=1<<p;}rk[m]=__builtin_ctz(__builtin_popcount(im));km[m]=ker;if(rk[m]==4){GL.push_back(m);for(int j=0;j<4;j++)for(int p=1;p<16;p++)if(acts[m][p]==(1<<j))invs[m]|=p<<(4*j);}}for(int m=0;m<65536;m++)lm[m]=km[tr(m)];}
vector<M> mspan(vector<M> v){vector<M>s{0};for(M a:v){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
bool orth(M a,M b){return !__builtin_parity(a&b);}
template<size_t N> using Key=array<M,N>;
template<size_t N> struct Hash{size_t operator()(const Key<N>& k)const{uint64_t h=0;for(auto x:k)h=(h^x)*0x9e3779b97f4a7c15ULL;return h^(h>>32);}};
template<size_t N> Key<N> key(Key<N> b){M p[16]{};for(M x:b)while(x){int j=31-__builtin_clz(unsigned(x));if(p[j])x^=p[j];else{p[j]=x;break;}}for(int i=0;i<16;i++)if(p[i])for(int j=i+1;j<16;j++)if(p[j]>>i&1)p[j]^=p[i];int n=0;for(M x:p)if(x)b[n++]=x;assert(n==N);return b;}
struct G{M l,r; M operator()(M x)const{return mul(l,mul(x,r));}};vector<G> aut;
bool forbidden[65536],inD[65536];vector<M> ambient,basisD;uint64_t nodes[6]{},full[3]{},bad4[3]{},reps[3]{},leaves[3]{},extensions=0,eqpass=0,orbit4[3]{},affhist[14]{};unordered_set<Key<5>,Hash<5>> seen5;
void emit(const Key<5>&b,int k){full[k]++;Key<5> z=key(b),best=z;for(G g:aut){Key<5> t;for(int i=0;i<5;i++)t[i]=g(b[i]);best=min(best,key(t));}if(!seen5.insert(best).second)return;reps[k]++;cout<<k;for(M x:best)cout<<" "<<x;cout<<"\n";}
bool has4(const array<M,32>&s,int d){if(d<4)return false; if(d==4){for(int i=1;i<16;i++)if(rk[s[i]]!=4)return false;return true;}for(int h=1;h<32;h++){bool ok=true;for(int i=1;i<32;i++)if(!__builtin_parity(h&i)&&rk[s[i]]!=4){ok=false;break;}if(ok)return true;}return false;}
struct Affine {uint32_t piv[16]{};bool ok=true;int dim=0;
 void add(M m,int rhs){uint32_t z=m|(uint32_t(rhs)<<16);while(M(z)){int j=31-__builtin_clz(unsigned(M(z)));if(piv[j])z^=piv[j];else{piv[j]=z;dim++;return;}}if(z)ok=false;}
 M solve(M free)const{M x=free;for(int j=0;j<16;j++)if(piv[j]){int rhs=piv[j]>>16;int par=__builtin_parity(M(piv[j])&x);if(par!=rhs)x^=1<<j;}return x;}
};
M outer(int q,int p){M m=0;for(int j=0;j<4;j++)if(p>>j&1)m|=q<<(4*j);return m;}
void extend4(const array<int,32>&s,int rmask,int lmask,int k){leaves[k]++;Key<4> b;for(int i=0;i<4;i++)b[i]=ambient[s[1<<i]];Key<4> z=key(b),best=z;for(G g:aut){Key<4> t;for(int i=0;i<4;i++)t[i]=g(b[i]);best=min(best,key(t));}if(z!=best)return;orbit4[k]++;
 array<M,32> words{};for(int i=0;i<16;i++)words[i]=ambient[s[i]];
 Affine a;for(M r:RS)if(r)a.add(r,0);
 for(int p=1;p<16;p++)if(rmask>>p&1){int q=0;for(int j=1;j<16;j++)if(all_of(words.begin(),words.begin()+16,[&](M m){return !__builtin_parity(j&act(m,p));})){assert(!q);q=j;}assert(q);a.add(outer(q,p),1);}
 for(int p=1;p<16;p++)if(lmask>>p&1){int q=0;for(int j=1;j<16;j++)if(all_of(words.begin(),words.begin()+16,[&](M m){return !__builtin_parity(j&act(tr(m),p));})){assert(!q);q=j;}assert(q);a.add(outer(p,q),1);}
 if(!a.ok)return;eqpass++;for(M m:z){int j=31-__builtin_clz(unsigned(m));a.add(1<<j,0);}assert(a.ok);int f=16-a.dim;affhist[f]++;
 vector<int> free;for(int j=0;j<16;j++)if(!a.piv[j])free.push_back(j);assert((int)free.size()==f);for(int v=0;v<(1<<f);v++){M x=0;for(int j=0;j<f;j++)if(v>>j&1)x|=1<<free[j];x=a.solve(x);if(inD[x])continue;extensions++;int k2=k,r=rmask,l=lmask;bool good=true;for(int i=0;i<16;i++){M m=words[i]^x;words[i+16]=m;if(rk[m]<2||forbidden[m]||(r&km[m])||(l&lm[m])||(k2+=rk[m]==2)>2){good=false;break;}r|=km[m];l|=lm[m];}if(!good)continue;assert(r==65534&&l==65534);if(has4(words,5)){bad4[k2]++;continue;}Key<5> bb{b[0],b[1],b[2],b[3],x};emit(bb,k2);}}
void gen(int d,int prev,array<int,32>&s,int rmask,int lmask,int k){nodes[d]++;if(d==4){array<M,32>w{};for(int i=0;i<16;i++)w[i]=ambient[s[i]];if(!has4(w,4))extend4(s,rmask,lmask,k);return;}for(int p=prev+1;p<=dimD-4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(s[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(dimD-p-1));tail++){int v=(1<<p)|(tail<<(p+1));int r=rmask,l=lmask,k2=k;bool yes=true;for(int i=0;i<(1<<d);i++){int z=s[i]^v;s[i+(1<<d)]=z;M m=ambient[z];if(rk[m]<2||forbidden[m]||(r&km[m])||(l&lm[m])||(k2+=rk[m]==2)>2){yes=false;break;}r|=km[m];l|=lm[m];}if(yes)gen(d+1,p,s,r,l,k2);}}}
void prepR(){RS=mspan({I,A,C});assert(all_of(RS.begin()+1,RS.end(),[](M m){return rk[m]==4;}));for(int q=1;q<16;q++){int alpha=0;for(int a=1;a<16;a++){M m=outer(q,a);if(all_of(RS.begin(),RS.end(),[&](M r){return orth(m,r);})){assert(!alpha);alpha=a;D.push_back(m);}}assert(alpha);}for(M m:D){for(M n:D)if(m!=n)forbidden[m^n]=true;M a=m;while(a){int j=31-__builtin_clz(unsigned(a));if(db[j])a^=db[j];else{db[j]=a;break;}}}for(M m:db)if(m)basisD.push_back(m);dimD=basisD.size();assert(dimD==10);ambient=mspan(basisD);for(M m:ambient)inD[m]=true;for(M m:RS)if(m)for(M l:GL){M r=mul(invs[l],m);if(find(RS.begin(),RS.end(),mul(l,mul(A,r)))!=RS.end()&&find(RS.begin(),RS.end(),mul(l,mul(C,r)))!=RS.end())aut.push_back({tr(invs[l]),tr(invs[r])});}assert(aut.size()==168);}
int main(){init();prepR();array<int,32>s{};gen(0,-1,s,0,0,0);cerr<<"D rank "<<dimD<<" aut "<<aut.size()<<"\n";for(int i=0;i<5;i++)cerr<<"nodes "<<i<<" "<<nodes[i]<<"\n";for(int k=0;k<3;k++)cerr<<"k "<<k<<" leaves4 "<<leaves[k]<<" orbits4 "<<orbit4[k]<<" rawExtensions "<<full[k]<<" reps "<<reps[k]<<" bad4 at leaf "<<bad4[k]<<"\n";cerr<<"eqpass "<<eqpass<<" extensions "<<extensions<<"\n";for(int i=0;i<14;i++)if(affhist[i])cerr<<"aff "<<i<<" "<<affhist[i]<<"\n";return 0;}
