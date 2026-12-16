#define main compression_main
#include "rank7_compression_glue87.cpp"
#undef main
#include <unordered_map>
static int tr[256][256];
using Key=vector<B>;
struct Hash {size_t operator()(const Key&v)const{U h=1469598103934665603ULL;for(B c:v){h^=c;h*=1099511628211ULL;}return h;}};
vector<array<int,3>> triples(){vector<array<int,3>> ans;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q)ans.push_back({1,p,q});assert(ans.size()==2667);return ans;}
vector<array<int,4>> fours(){vector<array<int,4>> ans;for(auto T:triples())for(int z=T[2]+2;z<256;z+=2)if((z^T[1])>z&&(z^T[2])>z&&(z^T[1]^T[2])>z)ans.push_back({1,T[1],T[2],z});assert(ans.size()==11811);return ans;}
template<size_t N> vector<array<int,N>> reps(const vector<array<int,N>>&spaces,int target){vector<array<int,N>> out;unordered_map<Key,bool,Hash> seen;for(auto B:spaces){Key P;for(int i=0;i<(1<<N);i++){int x=0;for(int j=0;j<N;j++)if(i>>j&1)x^=B[j];P.push_back(x);}sort(P.begin(),P.end());if(seen.count(P))continue;out.push_back(B);for(int x:P)if(x){Key k;for(int y:P)k.push_back(mul[inv[x]][y]);sort(k.begin(),k.end());seen[k]=true;}}assert((int)out.size()==target);return out;}
int trace(int x){int t=0;for(int i=0;i<8;i++){t^=x;x=mul[x][x];}assert(t<2);return t;}
static M xperm(M b,int d){if(d&1)for(int i=0;i<4;i++)b.w[i]=((b.w[i]&0xaaaaaaaaaaaaaaaaull)>>1)|((b.w[i]&0x5555555555555555ull)<<1);if(d&2)for(int i=0;i<4;i++)b.w[i]=((b.w[i]&0xccccccccccccccccull)>>2)|((b.w[i]&0x3333333333333333ull)<<2);if(d&4)for(int i=0;i<4;i++)b.w[i]=((b.w[i]&0xf0f0f0f0f0f0f0f0ull)>>4)|((b.w[i]&0x0f0f0f0f0f0f0f0full)<<4);if(d&8)for(int i=0;i<4;i++)b.w[i]=((b.w[i]&0xff00ff00ff00ff00ull)>>8)|((b.w[i]&0x00ff00ff00ff00ffull)<<8);if(d&16)for(int i=0;i<4;i++)b.w[i]=((b.w[i]&0xffff0000ffff0000ull)>>16)|((b.w[i]&0x0000ffff0000ffffull)<<16);if(d&32)for(int i=0;i<4;i++)b.w[i]=(b.w[i]>>32)|(b.w[i]<<32);if(d&64){swap(b.w[0],b.w[1]);swap(b.w[2],b.w[3]);}if(d&128){swap(b.w[0],b.w[2]);swap(b.w[1],b.w[3]);}return b;}
static M multV[8][256];
static M multJoint[256][64][256];
static vector<int> jointGroups[256];
static B traceCode[256];
void prepH(array<int,3>H){for(int v=0;v<8;v++)for(int x=0;x<256;x++)multV[v][x]={};for(int t=0;t<256;t++){int e=0;for(int j=0;j<3;j++)e|=tr[H[j]][t]<<j;traceCode[t]=e;if(e)for(int x=1;x<256;x++)multV[e][x].set(mul[x][t]);}
 for(int r=2;r<256;r++){jointGroups[r].clear();vector<int> groups[64];for(int t=1;t<256;t++){int j=traceCode[t]*8+traceCode[mul[r][t]];if(j)groups[j].push_back(t);}for(int j=1;j<64;j++)if(!groups[j].empty()){jointGroups[r].push_back(j);for(int x=1;x<256;x++){M m;for(int t:groups[j])m.set(mul[x][t]);multJoint[r][j][x]=m;}}}}

// Test all linear maps from the three-dimensional input quotient, or stop at first nonzero.
struct LM {uint32_t val;int rank;};
vector<LM> mapsForCoset(const Key&C,bool stop=false){M masks[8];for(int v=1;v<8;v++){M bad;for(int x:C)bad|=multV[v][x];masks[v]=~bad;assert(masks[v].has(0));}
 // Pick a quotient basis whose first two masks are smallest, then extend arbitrarily.
 int p=1,q=2,r=4;for(int i=1;i<8;i++)if(masks[i].count()<masks[p].count())p=i;for(int i=1;i<8;i++)if(i!=p&&(q==p||masks[i].count()<masks[q].count()))q=i;assert(p!=q);for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&((r==p||r==q||r==(p^q))||masks[i].count()<masks[r].count()))r=i;assert(r!=p&&r!=q&&r!=(p^q));int idx[8]={};for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 vector<LM> out;bool found=false;masks[p].each([&](int a){if(found)return;M bs=masks[q]&xperm(masks[p^q],a);bs.each([&](int b){if(found)return;M cs=masks[r]&xperm(masks[p^r],a)&xperm(masks[q^r],b)&xperm(masks[p^q^r],a^b);cs.each([&](int c){if(found)return;if(!(a|b|c))return;int vals[8]={};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);int distinct=0;bool seen[256]={};for(int i=0;i<8;i++)if(!seen[vals[i]]){seen[vals[i]]=1;distinct++;}int rank=__builtin_ctz(distinct);out.push_back({(uint32_t)(vals[1]|(vals[2]<<8)|(vals[4]<<16)),rank});if(stop)found=true;});});});return out;}

struct RMap{uint32_t val;array<B,8> c;};
RMap rmap(uint32_t x){RMap r{x,{}};for(int v=1;v<8;v++)r.c[v]=((v&1)?x&255:0)^((v&2)?(x>>8)&255:0)^((v&4)?(x>>16)&255:0);return r;}
uint32_t outscale(uint32_t x,int d){return mul[x&255][d]|(uint32_t(mul[(x>>8)&255][d])<<8)|(uint32_t(mul[(x>>16)&255][d])<<16);}
using VM=array<M,8>;
struct CData{VM allowed;array<M,64> joint;vector<RMap> maps;};
static vector<CData> rr[256];
unordered_map<Key,vector<LM>,Hash> cache3;
pair<Key,int> canonD(const Key&C){Key best(C.size(),255);int d=0;for(int x:C){Key k;for(int y:C)k.push_back(mul[inv[x]][y]);sort(k.begin(),k.end());if(k<best){best=k;d=x;}}assert(d);return {best,d};}
void prepRows(int a){prepare(a);for(int r=2;r<256;r++){auto&R=rows[r];rr[r].clear();rr[r].resize(R.reps.size());for(int j=1;j<(int)R.reps.size();j++){
 auto& dat=rr[r][j];Key C;for(int s:R.S)C.push_back(s^R.reps[j]);for(int v=1;v<8;v++){M bad;for(int x:C)bad|=multV[v][x];dat.allowed[v]=~bad;assert(dat.allowed[v].has(0));}
 for(int k:jointGroups[r]){M bad;for(int x:C)bad|=multJoint[r][k][x];dat.joint[k]=~bad;assert(dat.joint[k].has(0));}
 // Only need actual lists for even generic directions. Other planes tested by masks.
 if((r&1)||R.S.size()!=16)continue;auto [key,d]=canonD(C);auto it=cache3.find(key);if(it==cache3.end())it=cache3.emplace(key,mapsForCoset(key)).first;dat.maps.push_back(rmap(0));for(auto m:it->second){auto mm=rmap(outscale(m.val,d));for(int v=1;v<8;v++)assert(dat.allowed[v].has(mm.c[v]));dat.maps.push_back(mm);}
 }}}
bool pairCheck(int r,int f,const RMap&A,const RMap&B){int j=rows[r].cls[f];if(!j)return false;const auto&m=rr[r][j].joint;for(int v:jointGroups[r])if(!m[v].has(A.c[v>>3]^B.c[v&7]))return false;return true;}
struct StatM{U prefix=0,scalar=0,pairs=0,loc=0,cross=0,fullScalar=0,last=0,leaves=0;};
// Enumerate all (f,g,Rp,Rq) on a prefix. A callback can stop on first solution.
template<class F> bool glue3(int p,int q,bool nonzero,StatM&stat,F fun){stat.prefix++;assert(rows[p].S.size()==16&&rows[q].S.size()==16&&!(p&1)&&!(q&1));int ratios[4],n=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++)ratios[n++]=mul[p^i][inv[q^j]];
 for(int fi=1;fi<(int)rows[p].reps.size();fi++){int f=rows[p].reps[fi];auto&A=rr[p][fi].maps;for(int g=0;g<256;g++)if(emod[g]==g){int gj=rows[q].cls[g],sj=rows[p^q].cls[f^g];if(!gj||!sj)continue;auto&B=rr[q][gj].maps;if(nonzero&&A.size()==1&&B.size()==1)continue;int zz[4];bool ok=true;for(int i=0;i<4;i++){zz[i]=f^mul[ratios[i]][g];if(!rows[ratios[i]].cls[zz[i]]){ok=false;break;}}if(!ok)continue;stat.scalar++;
 for(const auto&x:A)for(const auto&y:B){if(nonzero&&!(x.val|y.val))continue;stat.pairs++;bool ok=true;for(int v=1;v<8;v++)if(!rr[p^q][sj].allowed[v].has(x.c[v]^y.c[v])){ok=false;break;}if(!ok)continue;stat.loc++;for(int i=0;i<4;i++)if(!pairCheck(ratios[i],zz[i],x,y)){ok=false;break;}if(!ok)continue;stat.cross++;if(fun(f,g,x,y))return true;}
 }}return false;}
struct Plane{int i,j,r;};
bool fullP(int p,int q,int z,StatM&stat){assert(rows[p].S.size()==16&&rows[q].S.size()==16&&rows[z].S.size()==16);int P[16]={};for(int i=0;i<16;i++)P[i]=((i&1)?1:0)^((i&2)?p:0)^((i&4)?q:0)^((i&8)?z:0);vector<Plane> planes;for(int i=1;i<16;i++)for(int j=i+1;j<16;j++)if((i^j)>j&&(i&8||j&8))planes.push_back({i,j,mul[P[i]][inv[P[j]]]});assert(planes.size()==28);
 return glue3(p,q,false,stat,[&](int f,int g,const RMap&A,const RMap&B){for(int h=0;h<256;h++)if(emod[h]==h){int F[16]={};for(int i=0;i<16;i++)F[i]=((i&2)?f:0)^((i&4)?g:0)^((i&8)?h:0);int C[28];bool ok=true;for(int k=0;k<28;k++){auto e=planes[k];C[k]=F[e.i]^mul[e.r][F[e.j]];if(!rows[e.r].cls[C[k]]){ok=false;break;}}if(!ok)continue;stat.fullScalar++;
 auto& D=rr[z][rows[z].cls[h]].maps;for(const auto&W:D){if(!(A.val|B.val|W.val))continue;stat.last++;RMap G[16];for(int i=0;i<16;i++)G[i]=rmap(((i&2)?A.val:0)^((i&4)?B.val:0)^((i&8)?W.val:0));bool ok=true;for(int k=0;k<28;k++){auto e=planes[k];if(!pairCheck(e.r,C[k],G[e.i],G[e.j])){ok=false;break;}}if(ok){stat.leaves++;return true;}}
 }return false;});}
int main(int argc,char**argv){init();for(int x=0;x<256;x++)for(int y=0;y<256;y++)tr[x][y]=trace(mul[x][y]);auto Hs=reps(triples(),381);auto Ps=fours();auto tops=topclasses();int hb=argc>1?atoi(argv[1]):0,he=argc>2?atoi(argv[2]):1,ai=argc>3?atoi(argv[3]):0;int pb=argc>4?atoi(argv[4]):0,pe=argc>5?atoi(argv[5]):11811;FILE* w=fopen(argc>6?argv[6]:"ci3-full.wit","w");assert(w);
 for(int hi=hb;hi<he;hi++){auto H=Hs[hi];prepH(H);cache3.clear();for(int a:tops)if(!ai||a==tops[ai-1]){prepRows(a);StatM st;int covered=0,uncov=0,survivors=0;int8_t prefix[256][256]={};
 for(int pi=pb;pi<pe;pi++){auto B=Ps[pi];int v[8]={};for(int i=1;i<8;i++)for(int j=0;j<3;j++)if(i>>j&1)v[i]^=B[j+1];int forced=0,fp=0,fq=0,fz=0;vector<pair<int,int>> tests;
 for(int i=1;i<8;i++)for(int j=i+1;j<8;j++)if((i^j)>j){int p=v[i],q=v[j],r=p^q;if(rows[p].S.size()!=16||rows[q].S.size()!=16||rows[r].S.size()!=16)continue;array<int,3> c={p,q,r};sort(c.begin(),c.end());tests.push_back({c[0],c[1]});}
 assert(!tests.empty());for(auto [p,q]:tests){if(!prefix[p][q])prefix[p][q]=glue3(p,q,true,st,[](int,int,const RMap&,const RMap&){return true;})?1:-1;if(prefix[p][q]<0){forced++;fp=p;fq=q;if(forced>=2)break;}}
 if(forced>=2){covered++;continue;}uncov++;
 if(!fp){fp=tests[0].first;fq=tests[0].second;}
 for(int i=1;i<8;i++)if(v[i]!=fp&&v[i]!=fq&&v[i]!=(fp^fq)&&rows[v[i]].S.size()==16){fz=v[i];break;}assert(fz);
 if(fullP(fp,fq,fz,st)){survivors++;fprintf(w,"%d %d %d %d %d %d %d\n",a,H[1],H[2],B[1],B[2],B[3],forced);fflush(w);}
 }
 printf("CASE %d %d %d A %d P %d %d covered %d uncov %d survivors %d prefix %llu scalar %llu pairs %llu local %llu cross %llu fullScalar %llu last %llu cache %zu\n",hi,H[1],H[2],a,pb,pe,covered,uncov,survivors,(unsigned long long)st.prefix,(unsigned long long)st.scalar,(unsigned long long)st.pairs,(unsigned long long)st.loc,(unsigned long long)st.cross,(unsigned long long)st.fullScalar,(unsigned long long)st.last,cache3.size());fflush(stdout);
 }}fclose(w);}
