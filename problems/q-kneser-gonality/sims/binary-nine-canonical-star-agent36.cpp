#include <bits/stdc++.h>
using namespace std; using U=uint32_t;using U64=uint64_t;
U M[32][32],I[32],Tr[32],X[16];
U mul(U a,U b){U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
void init(){for(U a=0;a<32;a++)for(U b=0;b<32;b++)M[a][b]=mul(a,b);for(U a=1;a<32;a++)for(U b=1;b<32;b++)if(M[a][b]==1)I[a]=b;for(U a=0;a<32;a++){U x=a;for(int j=0;j<5;j++){Tr[a]^=x;x=M[x][x];}}for(U a=0;a<16;a++)X[a]=(a<<1)^Tr[a<<1];}
U ev(U mat,U v,int n=5){U r=0;while(v){int j=__builtin_ctz(v);v&=v-1;r^=(mat>>(n*j))&((1u<<n)-1);}return r;}
struct Mask {U64 a[8]{};void set(U u){a[u>>6]|=1ull<<(u&63);}int count()const{int n=0;for(int j=0;j<8;j++)n+=__builtin_popcountll(a[j]);return n;}bool any()const{return a[0]|a[1]|a[2]|a[3]|a[4]|a[5]|a[6]|a[7];}};
inline U64 xshift(U64 a,U v){if(v&1)a=((a&0x5555555555555555ull)<<1)|((a>>1)&0x5555555555555555ull);if(v&2)a=((a&0x3333333333333333ull)<<2)|((a>>2)&0x3333333333333333ull);if(v&4)a=((a&0x0f0f0f0f0f0f0f0full)<<4)|((a>>4)&0x0f0f0f0f0f0f0f0full);if(v&8)a=((a&0x00ff00ff00ff00ffull)<<8)|((a>>8)&0x00ff00ff00ff00ffull);if(v&16)a=((a&0x0000ffff0000ffffull)<<16)|((a>>16)&0x0000ffff0000ffffull);if(v&32)a=(a<<32)|(a>>32);return a;}
Mask allow[32]; // all 9-bit columns (low 5 bits F', high 4 bits L)
Mask translated[32][512]; // all XOR translates of allow[w]
U64 counts[6],sols,pruned;
U Bpack,Ucode,Pcode;
using Key=uint64_t;
using Mat=array<U,9>;
unordered_set<Key> result;
Mat witness={32,97,128,256,18,1,35,27,54};bool witnessed=false;
Mat core(U a){Mat R{};for(int j=0;j<4;j++)R[j]=M[a][X[1u<<j]];for(int j=0;j<5;j++)R[j+4]=M[M[a][a]][1u<<j]|((M[a][1u<<j]>>1)<<5);return R;}
void normalize(Mat &N){U a=M[N[0]&31][I[X[1]]];auto R=core(a);for(int j=0;j<9;j++)N[j]^=R[j];assert(!(N[0]&31));}
Mat scale(const Mat&N,U s){Mat A{};for(int j=0;j<4;j++)A[j]=M[s][N[j]&31]|(N[j]&480);for(int j=0;j<5;j++){U w=M[s][1u<<j],v=0;for(int k=0;k<5;k++)if(w>>k&1)v^=N[4+k];A[4+j]=M[s][v&31]|(v&480);}return A;}
Key key(const Mat&N){assert(!(N[0]&31));Key k=0;for(int j=1;j<4;j++)k|=Key(N[j]&31)<<(5*(j-1));for(int j=4;j<9;j++)k|=Key(N[j])<<(15+9*(j-4));return k;}
Mat unkey(U p,Key k){Mat N{};for(int j=0;j<4;j++)N[j]=(p>>(4*j)&15)<<5;for(int j=1;j<4;j++)N[j]|=k>>(5*(j-1))&31;for(int j=4;j<9;j++)N[j]=k>>(15+9*(j-4))&511;return N;}
bool invertible(Mat a){U piv[9]={};for(U v:a){while(v){int j=__builtin_ctz(v);if(!piv[j]){piv[j]=v;break;}v^=piv[j];}if(!v)return false;}return true;}
bool compatible(const Mat&N){for(U a=0;a<32;a++){Mat R=core(a);for(int j=0;j<9;j++)R[j]^=N[j];if(!invertible(R))return false;}return true;}
void save(const array<U,32>&lev,const array<U,32>&wmap){Mat N{};U B=0;for(int j=0;j<4;j++){U p=ev(Pcode,1u<<j,4),b=ev(Bpack,p);B|=b<<(5*j);N[j]=b|(p<<5);}for(int j=0;j<5;j++){U q=find(wmap.begin(),wmap.end(),1u<<j)-wmap.begin();assert(q<32);U h=lev[q],l=h>>5,f=(h&31)^ev(B,l);N[j+4]=f|(ev(Pcode,l,4)<<5);}normalize(N);assert(compatible(N));if(N==witness)witnessed=true;for(U s=1;s<=((Bpack>>5&31)?31:1);s++)result.insert(key(scale(N,s)));}
bool dfs(int k,const array<U,32>&lev,const array<U,32>&wmap){counts[k]++;if(k==5){sols++;save(lev,wmap);return false;}
 Mask m=allow[wmap[1u<<k]];
 for(U v=1;v<(1u<<k);v++){const Mask &n=translated[wmap[v|(1u<<k)]][lev[v]];for(int i=0;i<8;i++)m.a[i]&=n.a[i];if(!m.any()){pruned++;return false;}}
 for(int j=0;j<8;j++)for(U64 a=m.a[j];a;a&=a-1){U c=64*j+__builtin_ctzll(a);array<U,32> next=lev;for(U v=0;v<(1u<<k);v++)next[v|(1u<<k)]=lev[v]^c;if(dfs(k+1,next,wmap))return true;}
 return false;}
unordered_set<Key> enumerate(U code){Ucode=code;Pcode=0;result.clear();fill(begin(counts),end(counts),0);sols=pruned=0;U u[16],inv[16];U used=0;for(U x=0;x<16;x++){U y=ev(Ucode,x,4);assert(!(used>>y&1));used|=1u<<y;u[x]=X[y];inv[y]=x;}for(int j=0;j<4;j++)Pcode|=inv[1u<<j]<<(4*j);U64 start=time(0);
 U forbiddenbase[32][16][32];
 for(U w=1;w<32;w++)for(U l=0;l<16;l++)for(U r=0;r<32;r++){U x=r^Tr[r],ux=u[x>>1];forbiddenbase[w][l][r]=M[M[r][I[w]]][X[l]^ux^r];}
 for(int n=0;n<2048;n++){U b1=n>>10,b2=n&31,b3=(n>>5)&31;Bpack=(b1<<5)|(b2<<10)|(b3<<15);U b[16];for(U x=0;x<16;x++)b[x]=ev(Bpack,x);
 bool good=true;for(U w=1;w<32;w++){allow[w]=Mask{};for(U l=0;l<16;l++){U bad=0;for(U r=0;r<32;r++)bad|=1u<<(b[(r^Tr[r])>>1]^forbiddenbase[w][l][r]);U a=~bad;for(;a;a&=a-1)allow[w].set((l<<5)|__builtin_ctz(a));}if(!allow[w].any()){good=false;break;}}
 if(good){for(U w=1;w<32;w++)for(U c=0;c<512;c++){Mask &m=translated[w][c];for(int j=0;j<8;j++)m.a[j]=xshift(allow[w].a[j^(c>>6)],c&63);}array<U,32>wmap{};U span=1;for(int k=0;k<5;k++){U w=0;int best=10000;for(U t=1;t<32;t++)if(!(span>>t&1)){int v=0;for(U s=span;s;s&=s-1)v+=allow[t^__builtin_ctz(s)].count();if(v<best){best=v;w=t;}}for(U v=0;v<(1u<<k);v++){wmap[v|(1u<<k)]=wmap[v]^w;span|=1u<<wmap[v|(1u<<k)];}}dfs(0,array<U,32>{},wmap);}
 }cout<<"U "<<Ucode<<" P "<<Pcode<<" reduced "<<sols<<" cosets "<<result.size()<<" seconds "<<time(0)-start<<endl;for(Key k:result)assert(compatible(unkey(Pcode,k)));return result;}
U mul16(U a,U b){U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&16)a^=19;}return c;}
U inverse(U p){U q=0;for(int j=0;j<4;j++){U v=0;while(ev(p,v,4)!=(1u<<j))v++;q|=v<<(4*j);}return q;}
int main(){init();assert(compatible(witness));auto id=enumerate(0x8421);assert(id.empty());map<U,unordered_set<Key>> D;size_t total=0;for(U a=1;a<16;a++){U p=0;for(int j=0;j<4;j++)p|=ev(0x8431,mul16(a,1u<<j),4)<<(4*j);auto S=enumerate(inverse(p));assert(Pcode==p);total+=S.size();D.emplace(p,move(S));}assert(witnessed&&D.size()==15&&D[0x8431].size()==62&&total==70029);uint64_t checks=0,triangles=0;int triples=0;for(auto &[p,A]:D)for(auto &[q,B]:D)if(p<q&&q<(p^q)){auto &C=D.at(p^q);array<const unordered_set<Key>*,3> sets{&A,&B,&C};sort(sets.begin(),sets.end(),[](auto a,auto b){return a->size()<b->size();});triples++;for(auto x:*sets[0])for(auto y:*sets[1]){checks++;triangles+=sets[2]->count(x^y);}}cout<<"total cosets "<<total<<" triples "<<triples<<" checks "<<checks<<" triangles "<<triangles<<endl;assert(triples==35&&checks==221245264&&triangles==0);cout<<"PASS\n";}
