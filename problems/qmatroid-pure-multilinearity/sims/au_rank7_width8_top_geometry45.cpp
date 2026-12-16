#include <bits/stdc++.h>
using namespace std; using M=uint16_t;
const M I=0x8421;
uint8_t ev[65536][16]; bool good[65536];M inverses[65536]; vector<M> G,freeM;
int cls[65536];M change[65536];vector<M> heads;vector<vector<M>> cents;
M mul(M a,M b){return M(ev[a][b&15])|M(ev[a][b>>4&15])<<4|M(ev[a][b>>8&15])<<8|M(ev[a][b>>12])<<12;}
int fm(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&16)a^=19;}return c;}
int fpower(int a,int e){int r=1;while(e){if(e&1)r=fm(r,a);a=fm(a,a);e>>=1;}return r;}
int pc[16][16];
void init(){for(int a=0;a<65536;a++){for(int x=1;x<16;x++){int bit=__builtin_ctz(x);ev[a][x]=ev[a][x^(1<<bit)]^((a>>(4*bit))&15);}bool ok=1;for(int x=1;x<16;x++)if(!ev[a][x]){ok=0;break;}if(ok){good[a]=1;G.push_back(a);M r=0;for(int x=1;x<16;x++){int y=ev[a][x];if((y&(y-1))==0){assert(y);r|=M(x)<<(4*__builtin_ctz(y));}}inverses[a]=r;}}
for(M a:G)if(good[a^I])freeM.push_back(a);fill(cls,cls+65536,-1);for(M a:freeM)if(cls[a]<0){int k=heads.size();heads.push_back(a);vector<M> cent;for(M t:G){M b=mul(mul(t,a),inverses[t]);cls[b]=k;change[b]=inverses[t];if(b==a)cent.push_back(t);}cents.push_back(cent);}
int c=0;for(int x=1;x<16;x++)for(int y=x+1;y<16;y++)if(!pc[x][y]){++c;for(int d=1;d<16;d++){int t[3]={fm(x,d),fm(y,d),fm(x^y,d)};for(int a:t)for(int b:t)if(a!=b)pc[a][b]=c;}}assert(c==3);
}
uint32_t canon(M a,M b){int k=cls[a];M t=change[a], ti=inverses[t];assert(mul(mul(t,a),ti)==heads[k]);b=mul(mul(t,b),ti);M z=65535;for(M h:cents[k])z=min(z,mul(mul(h,b),inverses[h]));return (uint32_t(heads[k])<<16)|z;}
vector<uint32_t> classify(){set<uint32_t> pairs;for(M a:heads)for(M b:freeM)if(good[a^b]&&good[I^a^b])pairs.insert(canon(a,b));cerr<<"ordered conj pairs "<<pairs.size()<<"\n";set<uint32_t> seen;vector<uint32_t> types;for(uint32_t key:pairs)if(!seen.count(key)){types.push_back(key);M a=key>>16,b=key&65535;M p[8]={0,I,a,M(I^a),b,M(I^b),M(a^b),M(I^a^b)};set<uint32_t> orb;for(int x=1;x<8;x++)for(int y=1;y<8;y++)if(y!=x)for(int z=1;z<8;z++)if(z!=x&&z!=y&&z!=(x^y)){M a1=mul(inverses[p[x]],p[y]);M b1=mul(inverses[p[x]],p[z]);orb.insert(canon(a1,b1));}for(auto o:orb)seen.insert(o);cerr<<"TYPE "<<a<<" "<<b<<" orbit "<<orb.size()<<"\n";}assert(seen==pairs);return types;}
uint32_t groundcanon(M a,M b){M p[8]={0,I,a,M(I^a),b,M(I^b),M(a^b),M(I^a^b)};uint32_t best=~uint32_t(0);for(int x=1;x<8;x++){M xi=inverses[p[x]];M n[8];for(int y=1;y<8;y++)n[y]=mul(xi,p[y]);for(int y=1;y<8;y++)if(y!=x)for(int z=1;z<8;z++)if(z!=x&&z!=y&&z!=(x^y))best=min(best,(uint32_t(n[y])<<16)|n[z]);}return best;}

struct Mask {uint64_t w[4]; Mask(bool all=false){fill(w,w+4,all?~uint64_t(0):0);} void set(int x){w[x/64]|=1ull<<(x%64);} void reset(int x){w[x/64]&=~(1ull<<(x%64));} bool has(int x) const{return (w[x/64]>>(x%64))&1;} bool any()const{return w[0]||w[1]||w[2]||w[3];} void intersect(const Mask& b){for(int i=0;i<4;i++)w[i]&=b.w[i];} void subtract(const Mask& b){for(int i=0;i<4;i++)w[i]&=~b.w[i];}};
int lc[256],line[256],special=0,rep[4];Mask allow[4][256];
void initcolors(){map<int,int> sizes;for(int x=1;x<16;x++)for(int y=x+1;y<16;y++)sizes[pc[x][y]]++;for(auto [c,s]:sizes)if(s==15)special=c;assert(special);
for(int a=0;a<16;a++)for(int b=0;b<16;b++){int v=a+16*b;lc[v]=-1;line[v]=-1;if(!v)continue;if(!a||!b){for(int p=1;p<16;p++)for(int q=p+1;q<16;q++){auto f=[&](int t){return fm(a,fpower(t,2)^t)^fm(b,fpower(t,8)^t);};assert(fm(f(p),q)!=fm(f(q),p));}lc[v]=0;continue;}int slope=fm(b,fpower(a,14));line[v]=slope;int c=0,planes=0;for(int p=1;p<16;p++)for(int q=p+1;q<16;q++)if((p^q)>q){auto f=[&](int t){return fm(a,fpower(t,2)^t)^fm(b,fpower(t,8)^t);};if(fm(f(p),q)==fm(f(q),p)){if(c)assert(c==pc[p][q]);c=pc[p][q];planes++;}}assert(c&&planes==(c==special?1:3));lc[v]=c;if(a==1&&(!rep[c]||v<rep[c]))rep[c]=v;}
// All diagonal scalings with ratio of order dividing five preserve colors and common slopes.
for(int d=1;d<16;d++)if(fpower(d,5)==1)for(int a=0;a<16;a++)for(int b=0;b<16;b++)if(a||b)assert(lc[a+16*b]==lc[a+16*fm(d,b)]);
for(int x=1;x<256;x++){int target=lc[x]==0?((x&15)?1:16):rep[lc[x]];bool ok=false;for(int s=1;s<16;s++)for(int t=1;t<16;t++)if(fpower(fm(t,fpower(s,14)),5)==1&&fm(s,x&15)+16*fm(t,x>>4)==target)ok=true;assert(ok);}
for(int c=1;c<=3;c++)for(int d=0;d<256;d++)for(int x=1;x<256;x++)if(lc[x]==0||lc[x]==c)allow[c][d].set(x^d);
}
struct Search{
 M a,b;int type;
 int C[16][16]={},E[16][16]={}; vector<pair<int,int>> R[16];vector<pair<int,int>> fibers[65536];vector<int> ekeys;
 int F[16]={},J[16]={};Mask gallow[16];uint64_t fn=0,nonempty=0,gn=0,passes=0;ofstream *out;
 Search(int k,M aa,M bb,ofstream *o):a(aa),b(bb),type(k),out(o){int nr=0;for(int u=0;u<16;u++)for(int v=0;v<16;v++)if(u||v){int w=ev[a][u]^ev[b][v];int rows[3]={u,v,w};int x=0,y=0;for(int z:rows)if(z){if(!x)x=z;else if(z!=x&&!y)y=z;}assert(x&&y);if(w!=0&&w!=x&&w!=y&&w!=(x^y))continue;if(u!=0&&u!=x&&u!=y&&u!=(x^y))continue;if(v!=0&&v!=x&&v!=y&&v!=(x^y))continue;int c=pc[x][y],e=(1<<x)|(1<<y)|(1<<(x^y));assert(c);C[u][v]=c;E[u][v]=e;R[v].push_back({u,c});if(fibers[e].empty())ekeys.push_back(e);fibers[e].push_back({u,v});nr++;}assert(nr==105&&R[0].size()==15&&ekeys.size()==35);for(int v=1;v<16;v++)assert(R[v].size()==6);for(int e:ekeys)assert(fibers[e].size()==3);}
 bool parity(){for(int e:ekeys){auto &r=fibers[e];auto [u0,v0]=r[0];if(C[u0][v0]==special)continue;int s[3];for(int i=0;i<3;i++){auto [u,v]=r[i];s[i]=line[F[u]^J[v]];}if((s[0]>0&&(s[0]==s[1]||s[0]==s[2]))||(s[1]>0&&s[1]==s[2]))return false;}return true;}
 void dfsG(int k){if(k==4){gn++;if(parity()){passes++;(*out)<<type<<" "<<a<<" "<<b;for(int x:{1,2,4,8})*out<<" "<<F[x];for(int x:{1,2,4,8})*out<<" "<<J[x];*out<<"\n";}return;}int n=1<<k;Mask m=gallow[n];for(int x=1;x<n;x++){Mask trans; // xor shift mask; optimized bit operations later if needed
 for(int j=0;j<4;j++){uint64_t z=gallow[n+x].w[j];while(z){int t=__builtin_ctzll(z);trans.set((64*j+t)^J[x]);z&=z-1;}}m.intersect(trans);if(!m.any())return;}
 for(int j=0;j<4;j++){uint64_t z=m.w[j];while(z){int t=__builtin_ctzll(z),y=64*j+t;z&=z-1;for(int x=0;x<n;x++)J[n+x]=J[x]^y;dfsG(k+1);}}}
 void finishF(){fn++;Mask forbidden;for(int x:F)forbidden.set(x);for(int v=1;v<16;v++){Mask m(true);m.subtract(forbidden);for(auto [u,c]:R[v]){m.intersect(allow[c][F[u]]);if(!m.any())return;}gallow[v]=m;}nonempty++;dfsG(0);}
 void dfsF(int k){if(k==4){finishF();return;}int n=1<<k;Mask m(true);for(int x=0;x<n;x++){m.intersect(allow[C[n+x][0]][F[x]]);m.reset(F[x]);if(!m.any())return;}if(k==0){Mask only;only.set(1);only.set(16);only.set(rep[C[1][0]]);m.intersect(only);}for(int j=0;j<4;j++){uint64_t z=m.w[j];while(z){int t=__builtin_ctzll(z),y=64*j+t;z&=z-1;for(int x=0;x<n;x++)F[n+x]=F[x]^y;dfsF(k+1);}}}
};
int main(int argc,char**argv){init();initcolors();auto types=classify();vector<M> H;for(M s:G){bool ok=1;for(int x=1;x<16&&ok;x++)for(int y=x+1;y<16;y++)if(pc[x][y]!=pc[ev[s][x]][ev[s][y]]){ok=0;break;}if(ok)H.push_back(s);}cerr<<"color preserving output group "<<H.size()<<"\n";
set<M> normalizer;for(int c=1;c<16;c++)for(int k:{1,4}){M s=0;for(int i=0;i<4;i++)s|=M(fm(c,fpower(1<<i,k)))<<(4*i);normalizer.insert(s);}assert(set<M>(H.begin(),H.end())==normalizer);
set<M> used;vector<M> cos;for(M s:G)if(!used.count(s)){cos.push_back(s);for(M h:H)used.insert(mul(h,s));}assert(used.size()==G.size());cerr<<"cosets "<<cos.size()<<"\n";
ofstream out(argc>1?argv[1]:"survivors.txt");uint64_t totalF=0,totalNonempty=0,totalG=0,totalPass=0;for(int k=0;k<(int)types.size();k++){M a=types[k]>>16,b=types[k]&65535;set<uint32_t> keys;for(M s:cos){M aa=mul(mul(s,a),inverses[s]),bb=mul(mul(s,b),inverses[s]);uint32_t best=~uint32_t(0);for(M h:H)best=min(best,groundcanon(mul(mul(h,aa),inverses[h]),mul(mul(h,bb),inverses[h])));keys.insert(best);}cerr<<"TYPE "<<k<<" relative types "<<keys.size()<<"\n";uint64_t f=0,nonempty=0,g=0,pass=0;int ct=0;for(auto key:keys){auto q=make_unique<Search>(k,key>>16,key&65535,&out);q->dfsF(0);f+=q->fn;nonempty+=q->nonempty;g+=q->gn;pass+=q->passes;ct++;if(q->passes){for(M t:{M(key>>16),M(key&65535)})for(int x=0;x<16;x++)assert(ev[t][x]==fm(ev[t][1],x));}if(q->passes)cout<<"SURV "<<k<<" "<<(key>>16)<<" "<<(key&65535)<<" "<<q->fn<<" "<<q->nonempty<<" "<<q->gn<<" "<<q->passes<<"\n";}
cout<<"COUNT "<<k<<" "<<ct<<" "<<f<<" "<<nonempty<<" "<<g<<" "<<pass<<"\n";totalF+=f;totalNonempty+=nonempty;totalG+=g;totalPass+=pass;}
cout<<"TOTAL "<<totalF<<" "<<totalNonempty<<" "<<totalG<<" "<<totalPass<<"\n";
}
