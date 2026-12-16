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
void prepH(array<int,3>H){for(int v=0;v<8;v++)for(int x=0;x<256;x++)multV[v][x]={};for(int t=1;t<256;t++){int e=0;for(int j=0;j<3;j++)e|=tr[H[j]][t]<<j;if(e)for(int x=1;x<256;x++)multV[e][x].set(mul[x][t]);}}
// Test all linear maps from the three-dimensional input quotient, or stop at first nonzero.
struct LM {uint32_t val;int rank;};
vector<LM> mapsForCoset(const Key&C,bool stop=false){M masks[8];for(int v=1;v<8;v++){M bad;for(int x:C)bad|=multV[v][x];masks[v]=~bad;assert(masks[v].has(0));}
 // Pick a quotient basis whose first two masks are smallest, then extend arbitrarily.
 int p=1,q=2,r=4;for(int i=1;i<8;i++)if(masks[i].count()<masks[p].count())p=i;for(int i=1;i<8;i++)if(i!=p&&(q==p||masks[i].count()<masks[q].count()))q=i;assert(p!=q);for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&((r==p||r==q||r==(p^q))||masks[i].count()<masks[r].count()))r=i;assert(r!=p&&r!=q&&r!=(p^q));int idx[8]={};for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 vector<LM> out;bool found=false;masks[p].each([&](int a){if(found)return;M bs=masks[q]&xperm(masks[p^q],a);bs.each([&](int b){if(found)return;M cs=masks[r]&xperm(masks[p^r],a)&xperm(masks[q^r],b)&xperm(masks[p^q^r],a^b);cs.each([&](int c){if(found)return;if(!(a|b|c))return;int vals[8]={};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);int distinct=0;bool seen[256]={};for(int i=0;i<8;i++)if(!seen[vals[i]]){seen[vals[i]]=1;distinct++;}int rank=__builtin_ctz(distinct);out.push_back({(uint32_t)(vals[1]|(vals[2]<<8)|(vals[4]<<16)),rank});if(stop)found=true;});});});return out;}

struct RMap{uint32_t val;array<B,8> c;};
RMap rmap(uint32_t x){RMap r{x,{}};for(int v=1;v<8;v++)r.c[v]=((v&1)?x&255:0)^((v&2)?(x>>8)&255:0)^((v&4)?(x>>16)&255:0);return r;}
uint32_t outscale(uint32_t x,int d){return mul[x&255][d]|(uint32_t(mul[(x>>8)&255][d])<<8)|(uint32_t(mul[(x>>16)&255][d])<<16);}

using Mat=uint64_t;
Mat matrix(array<int,3>H,uint32_t val){Mat R=0;auto m=rmap(val);for(int j=0;j<8;j++){int t=1<<j,v=0;for(int k=0;k<3;k++)v|=tr[H[k]][t]<<k;R|=(Mat)m.c[v]<<(8*j);}return R;}

#include <unordered_set>
struct Support{int rank,id,scale;};
static vector<vector<B>> supp;
static unordered_map<U,Support> supportIndex;
U suppkey(const vector<B>&S){U k=0;for(int x:S)k=(k<<8)|x;return k;}
void prepSupports(){supp={{1}};for(int b=2;b<256;b+=2){vector<B> X={1,(B)b,(B)(b^1)};sort(X.begin(),X.end());if(supportIndex.count(suppkey(X)))continue;int i=supp.size();supp.push_back(X);for(int c=1;c<256;c++){vector<B>Y;for(int x:X)Y.push_back(mul[c][x]);sort(Y.begin(),Y.end());supportIndex.emplace(suppkey(Y),Support{2,i,c});}}assert(supp.size()==44);auto Hs=reps(triples(),381);for(auto H:Hs){vector<B>X;for(int i=1;i<8;i++){int x=0;for(int j=0;j<3;j++)if(i>>j&1)x^=H[j];X.push_back(x);}sort(X.begin(),X.end());int id=supp.size();supp.push_back(X);for(int c=1;c<256;c++){vector<B>Y;for(int x:X)Y.push_back(mul[c][x]);sort(Y.begin(),Y.end());assert(supportIndex.emplace(suppkey(Y),Support{3,id,c}).second);}}
 for(int x=1;x<256;x++)supportIndex.emplace(x,Support{1,0,x});assert(supp.size()==425);
}

Mat scaleOut(Mat R,int c){Mat ans=0;for(int j=0;j<8;j++)ans|=(Mat)mul[(R>>(8*j))&255][c]<<(8*j);return ans;}
int matapply(Mat R,int t){int y=0;while(t){int j=__builtin_ctz(t);y^=(R>>(8*j))&255;t&=t-1;}return y;}
Mat compose(Mat R,int c){Mat ans=0;for(int j=0;j<8;j++)ans|=(Mat)matapply(R,mul[c][1<<j])<<(8*j);return ans;}
Mat conjugate(Mat R,int c){return scaleOut(compose(R,inv[c]),c);}
int matrank(Mat R){int base[8]={},d=0;while(R){int x=R&255;R>>=8;while(x){int j=31-__builtin_clz(x);if(base[j])x^=base[j];else{base[j]=x;d++;break;}}}return d;}
Support imsupport(Mat R){vector<B>X={0};for(int j=0;j<8;j++){int v=(R>>(8*j))&255;if(find(X.begin(),X.end(),v)==X.end()){int n=X.size();for(int k=0;k<n;k++)X.push_back(X[k]^v);}}sort(X.begin(),X.end());assert(X.size()==2||X.size()==4||X.size()==8);X.erase(X.begin());return supportIndex.at(suppkey(X));}
struct RR{Mat R;int rank,hr,ir,hs,is;const Mat* cj=nullptr;int d=1;};
RR rr(Mat R,int hr,int hs){auto I=imsupport(R);return {R,I.rank,hr,I.id,hs,I.scale};}
static Mat scal[256],rankOne[256][256];
void prepMat(){for(int c=0;c<256;c++){for(int j=0;j<8;j++)scal[c]|=(Mat)mul[c][1<<j]<<(8*j);for(int h=0;h<256;h++){Mat r=0;for(int j=0;j<8;j++)if(tr[h][1<<j])r|=(Mat)c<<(8*j);rankOne[c][h]=r;}}}
struct KeyData{vector<RR> norm;vector<array<Mat,256>> cj;};
unordered_map<Key,KeyData,Hash> lists;
pair<Key,int> canonD(const Key&C){Key best(C.size(),255);int d=0;for(int x:C){Key k;for(int y:C)k.push_back(mul[inv[x]][y]);sort(k.begin(),k.end());if(k<best){best=k;d=x;}}assert(d);return {best,d};}
// All rank1/2 maps with row support normalized, using each H2 plane once.
void smallMaps(const Key&C,KeyData&dat){int T[16];for(int i=0;i<(int)C.size();i++)T[i]=inv[C[i]];uint16_t pat[256]={};for(int h=1;h<256;h++)for(int j=0;j<(int)C.size();j++)pat[h]|=tr[h][T[j]]<<j;
 // A rank-one row line normalized to <1>; solve linear output coefficient.
 for(int c=1;c<256;c++)if(!pat[c])dat.norm.push_back(rr(rankOne[c][1],0,1));
 // Enumerate adjoint maps with image plane normalized to <1,b>, then transpose to get normalized row support.
 for(int id=1;id<44;id++){int b=supp[id][1];if(b==1)b=supp[id][2];int bT[16];for(int j=0;j<(int)C.size();j++)bT[j]=mul[b][T[j]];for(int h=1;h<256;h++){uint16_t p=pat[h],q=pat[mul[b][h]];if(p&~q)continue;int piv[8]={};bool ok=true;for(int j=0;j<(int)C.size();j++){int lhs=((p>>j)&1?0:bT[j])^((q>>j)&1?T[j]:0),row=lhs|(((p>>j)&1)<<8);while(row&255){int k=31-__builtin_clz(row&255);if(!piv[k]){piv[k]=row;row=0;break;}row^=piv[k];}if(row){ok=false;break;}}if(!ok)continue;
 for(int z=1;z<256;z++)if(z!=h){bool yes=true;for(int v:piv)if(v&&tr[z][v&255]!=(v>>8)){yes=false;break;}if(yes)dat.norm.push_back(rr(rankOne[h][1]^rankOne[z][b],id,1));}}
 }}
void prepLists(int a){prepare(a);lists.clear();for(int r=2;r<256;r+=2)if(rows[r].S.size()==16){auto&R=rows[r];for(int c=1;c<(int)R.reps.size();c++){Key C;for(int s:R.S)C.push_back(s^R.reps[c]);lists[canonD(C).first];}}
 auto Hs=reps(triples(),381);for(int hi=0;hi<381;hi++){auto H=Hs[hi];prepH(H);for(auto&kv:lists){auto ms=mapsForCoset(kv.first);for(auto m:ms)if(m.rank==3)kv.second.norm.push_back(rr(matrix(H,m.val),44+hi,1));}}
 for(auto&kv:lists)smallMaps(kv.first,kv.second);
}

struct LD{const KeyData* dat;int d;M shifts;};
static vector<LD> rowData[256];
static unordered_map<const KeyData*,vector<M>> directions;
void prepDirection(int a){prepLists(a);directions.clear();for(auto&kv:lists){auto&dat=kv.second;auto&ms=directions[&dat];for(auto&rep:dat.norm){M m;for(int t=1;t<256;t++)m.set(mul[matapply(rep.R,t)][inv[t]]);assert(matrank(rep.R)>=1&&matrank(rep.R)<=3);for(int x:kv.first)assert(!m.has(x));ms.push_back(m);}}
 for(int r=2;r<256;r++){auto&R=rows[r];rowData[r].clear();rowData[r].resize(R.reps.size());for(int j=1;j<(int)R.reps.size();j++){auto&v=rowData[r][j];Key C;for(int s:R.S){C.push_back(s^R.reps[j]);v.shifts.set(s^R.reps[j]);}if(R.S.size()==16){auto [k,d]=canonD(C);auto it=lists.find(k);if(it!=lists.end()){v.dat=&it->second;v.d=d;}}}}
}
struct GEdge{int r,k;};
struct GStat{U T=0,scalar=0,local=0,tests=0,leaves=0,nogen=0;};
// L=<1,l>, outside residual constant at all p+L. Each new plane (p+t,s), s in L.
vector<GEdge> edges(int l,int p){int Q[]={0,1,l,l^1};vector<GEdge> ans;for(int i=1;i<4;i++)for(int j=0;j<4;j++)if(j<(j^i)){int r=mul[p^Q[j]][inv[Q[i]]],k=((j&2)?1:0)^((i&2)?r:0);ans.push_back({r,k});}assert(ans.size()==6);return ans;}
void groundScan(int a,int beginidx,int endidx,const char* path){prepDirection(a);FILE*out=fopen(path,"w");assert(out);GStat n;int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<beginidx||tid>=endidx)continue;int dirs[]={p,q,p^q};for(int l:dirs){int z=(l==p?q:p);n.T++;auto e=edges(l,z);int generic=0;for(auto v:e)generic+=rows[v.r].S.size()==16;if(!generic){n.nogen++;fprintf(out,"NOGEN %d %d %d\n",a,l,z);continue;}
 for(int i=1;i<(int)rows[l].reps.size();i++){int f=rows[l].reps[i];for(int g=0;g<256;g++)if(emod[g]==g){int j[6];bool ok=true;M all;int best=-1,size=1000000;for(int k=0;k<6;k++){j[k]=rows[e[k].r].cls[g^mul[e[k].k][f]];if(!j[k]){ok=false;break;}auto &d=rowData[e[k].r][j[k]];all|=d.shifts;if(d.dat){int z=d.dat->norm.size();if(z<size){size=z;best=k;}}}if(!ok)continue;n.scalar++;
 // A generic odd ratio may have canonical cosets missing from the even-r table: normalize r->r+1, whose S is unchanged. prepLists builds all even generic r, so every generic C key is present.
 assert(best>=0);if(size==0)continue;n.local++;auto &d=rowData[e[best].r][j[best]];M shifted;all.each([&](int x){shifted.set(mul[x][inv[d.d]]);});const auto&ms=directions.at(d.dat);for(size_t k=0;k<ms.size();k++){n.tests++;if(!(shifted&ms[k]).any()){n.leaves++;int ll=l,zz=z;for(int e=0;e<4;e++){ll=mul[ll][ll];zz=mul[zz][zz];}assert(ll==l&&zz==z);fprintf(out,"WIT %d %d %d %d %d %llu %d\n",a,l,z,f,g,(unsigned long long)d.dat->norm[k].R,d.d);}}
 }}
 }}assert(tid==2666);fclose(out);printf("GROUND3 %d %d %d T %llu scalar %llu local %llu tests %llu leaves %llu nogen %llu\n",a,beginidx,endidx,(unsigned long long)n.T,(unsigned long long)n.scalar,(unsigned long long)n.local,(unsigned long long)n.tests,(unsigned long long)n.leaves,(unsigned long long)n.nogen);fflush(stdout);}
int main(int argc,char**argv){init();for(int x=0;x<256;x++)for(int y=0;y<256;y++)tr[x][y]=trace(mul[x][y]);prepSupports();prepMat();auto tops=topclasses();int i=atoi(argv[1]);assert(i>=0&&i<8);groundScan(tops[i],atoi(argv[2]),atoi(argv[3]),argv[4]);}
