#include <bits/stdc++.h>
using namespace std; using M=uint16_t;
const M I=33825,A=4698,C=10141;
int rk[65536],km[65536],lm[65536];uint8_t act[65536][16];M invs[65536];vector<M> GL,D,R,Sbasis,Dbasis,quot;
M mul(M a,M b){M z=0;for(int j=0;j<4;j++)z|=act[a][(b>>(4*j))&15]<<(4*j);return z;}
M tr(M m){M n=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1)n|=1<<(4*j+i);return n;}
M outer(int q,int p){M m=0;for(int j=0;j<4;j++)if(p>>j&1)m|=q<<(4*j);return m;}
bool orth(M a,M b){return !__builtin_parity(a&b);}
vector<M> span(vector<M> const&v){vector<M>s{0};for(M a:v){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
struct Space{array<M,16>b{};int d=0;M reduce(M a)const{for(int j=15;j>=0;j--)if(a>>j&1)a^=b[j];return a;}bool add(M a){a=reduce(a);if(!a)return false;int j=31-__builtin_clz(unsigned(a));b[j]=a;d++;return true;}};
template<size_t N> using Key=array<M,N>;
template<size_t N> Key<N> key(Key<N> b){Space p;for(M x:b)p.add(x);assert(p.d==N);for(int i=0;i<16;i++)if(p.b[i])for(int j=i+1;j<16;j++)if(p.b[j]>>i&1)p.b[j]^=p.b[i];int n=0;for(M x:p.b)if(x)b[n++]=x;return b;}
template<size_t N> uint64_t hashkey(Key<N> const&b){static_assert(N<=4);uint64_t r=0;for(int i=0;i<N;i++)r|=uint64_t(b[i])<<(16*i);return r;}
struct G{M l,r; M operator()(M x)const{return mul(l,mul(x,r));}};vector<G> aut;
bool forbidden[65536];vector<M> ambient;uint32_t H[4][256];
void init(){
 for(int m=0;m<65536;m++){int im=1,ker=0;for(int p=1;p<16;p++){int j=__builtin_ctz(p);act[m][p]=act[m][p^(1<<j)]^((m>>(4*j))&15);im|=1<<act[m][p];if(!act[m][p])ker|=1<<p;}rk[m]=__builtin_ctz(__builtin_popcount(im));km[m]=ker;if(rk[m]==4){GL.push_back(m);for(int j=0;j<4;j++)for(int p=1;p<16;p++)if(act[m][p]==(1<<j))invs[m]|=p<<(4*j);}}
 for(int m=0;m<65536;m++)lm[m]=km[tr(m)];
 R=span({I,A,C});assert(all_of(R.begin()+1,R.end(),[](M m){return rk[m]==4;}));Space ds;for(int q=1;q<16;q++){int alpha=0;for(int a=1;a<16;a++){M m=outer(q,a);if(all_of(R.begin(),R.end(),[&](M r){return orth(m,r);})){assert(!alpha);alpha=a;D.push_back(m);if(ds.add(m))Dbasis.push_back(m);}}assert(alpha);}assert(ds.d==10);for(M m:D)for(M n:D)if(m!=n)forbidden[m^n]=true;
 ambient=span(Dbasis);Space ss=ds;for(int m=1;m<65536;m++)if(all_of(R.begin(),R.end(),[&](M r){return orth(m,r);})&&ss.add(m))quot.push_back(m);assert(ss.d==13&&quot.size()==3);Sbasis=Dbasis;Sbasis.insert(Sbasis.end(),quot.begin(),quot.end());
 for(M m:R)if(m)for(M l:GL){M r=mul(invs[l],m);if(find(R.begin(),R.end(),mul(l,mul(A,r)))!=R.end()&&find(R.begin(),R.end(),mul(l,mul(C,r)))!=R.end())aut.push_back({tr(invs[l]),tr(invs[r])});}assert(aut.size()==168);
 uint32_t ok[32]{};for(int i=0;i<32;i++)for(int h=1;h<32;h++)if(__builtin_parity(h&i))ok[i]|=1u<<h;
 for(int j=0;j<4;j++)for(int s=0;s<256;s++){uint32_t a=~1u;for(int i=0;i<8;i++)if(s>>i&1)a&=ok[8*j+i];H[j][s]=a;}
}
struct Coset{uint16_t r,l;uint8_t k,sing;bool ok;};
unordered_set<uint64_t> seen;uint64_t nodes[4]{},orbits=0,raw[3]{},emit[3]{},reject4=0,pairs=0,validCosets=0;int shard=0,nsh=1;
void extend(Key<3> b,int rm,int lm0,int k){
 auto z=key(b);uint64_t zz=hashkey(z);if(seen.count(zz))return;vector<G> stab;for(G g:aut){Key<3> t;for(int i=0;i<3;i++)t[i]=g(b[i]);t=key(t);seen.insert(hashkey(t));if(t==z)stab.push_back(g);}assert(!stab.empty());uint64_t id=orbits++;if(id%nsh!=shard)return;
 Space ws;for(M x:b)ws.add(x);vector<M> comp;for(M x:Dbasis)if(ws.add(x))comp.push_back(x);assert(comp.size()==7);comp.insert(comp.end(),quot.begin(),quot.end());auto reps=span(comp),w=span({b[0],b[1],b[2]});assert(reps.size()==1024&&w.size()==8);
 Coset info[1024]{};vector<int> valid[8];int wsng=0;for(int i=1;i<8;i++)if(rk[w[i]]<4)wsng|=1<<i;
 for(int t=128;t<1024;t++){int r=rm,l=lm0,kk=k,sing=0;bool good=true;for(int i=0;i<8;i++){M m=w[i]^reps[t];if(rk[m]<2||forbidden[m]||(r&km[m])||(l&lm[m])||(kk+=rk[m]==2)>2){good=false;break;}r|=km[m];l|=lm[m];if(rk[m]<4)sing|=1<<i;}if(good){info[t]={uint16_t(r^rm),uint16_t(l^lm0),uint8_t(kk-k),uint8_t(sing),true};valid[t>>7].push_back(t);validCosets++;}}
 for(int i=1;i<8;i++)for(int j=i+1;j<8;j++){if((i^j)<j)continue;for(int a:valid[i])for(int bb:valid[j]){int c=a^bb;auto u=info[a],v=info[bb],t=info[c];if(!t.ok||k+u.k+v.k+t.k>2||(u.r&v.r)||(u.r&t.r)||(v.r&t.r)||(u.l&v.l)||(u.l&t.l)||(v.l&t.l))continue;pairs++;assert((rm|u.r|v.r|t.r)==65534&&(lm0|u.l|v.l|t.l)==65534);if(H[0][wsng]&H[1][u.sing]&H[2][v.sing]&H[3][t.sing]){reject4++;continue;}int k2=k+u.k+v.k+t.k;raw[k2]++;Key<5> f{b[0],b[1],b[2],reps[a],reps[bb]};auto canon=key(f);bool keep=true;for(G g:stab){Key<5> y;for(int n=0;n<5;n++)y[n]=g(f[n]);if(key(y)<canon){keep=false;break;}}if(!keep)continue;emit[k2]++;cout<<k2;for(M x:canon)cout<<" "<<x;cout<<"\n";}}
}
void gen(int d,int prev,array<int,8>&s,int rm,int lm0,int k){nodes[d]++;if(d==3){extend({ambient[s[1]],ambient[s[2]],ambient[s[4]]},rm,lm0,k);return;}for(int p=prev+1;p<=7+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(s[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(9-p));tail++){int v=(1<<p)|(tail<<(p+1)),r=rm,l=lm0,kk=k;bool yes=true;for(int i=0;i<(1<<d);i++){int z=s[i]^v;s[i+(1<<d)]=z;M m=ambient[z];if(rk[m]<2||forbidden[m]||(r&km[m])||(l&lm[m])||(kk+=rk[m]==2)>2){yes=false;break;}r|=km[m];l|=lm[m];}if(yes)gen(d+1,p,s,r,l,kk);}}}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)shard=atoi(argv[1]);if(argc>2)nsh=atoi(argv[2]);assert(0<=shard&&shard<nsh);init();array<int,8>s{};gen(0,-1,s,0,0,0);cerr<<"orbits "<<orbits<<" seen "<<seen.size()<<" nodes";for(auto n:nodes)cerr<<" "<<n;cerr<<" validCosets "<<validCosets<<" pairs "<<pairs<<" reject4 "<<reject4<<"\n";for(int i=0;i<3;i++)cerr<<"k "<<i<<" raw "<<raw[i]<<" emit "<<emit[i]<<"\n";}
