#define main compression_main
#include "rank7_compression_glue87.cpp"
#undef main
#include <unordered_map>
static int trace[256][256],traceD[256];
static int orb[256];static vector<int> planeReps;
void init2(){init();for(int x=0;x<256;x++){int z=x,t=0;for(int j=0;j<8;j++){t^=z;z=mul[z][z];}assert(t==0||t==1);traceD[x]=t;}for(int x=0;x<256;x++)for(int y=0;y<256;y++)trace[x][y]=traceD[mul[x][y]];fill(orb,orb+256,-1);for(int b=2;b<256;b++)if(orb[b]<0){int i=planeReps.size();planeReps.push_back(b);vector<int>q={b};orb[b]=i;for(size_t k=0;k<q.size();k++){int x=q[k];for(int y:{x^1,(int)inv[x]})if(orb[y]<0){orb[y]=i;q.push_back(y);}}}assert(planeReps.size()==43);}
using Key=vector<B>;
struct Hash {size_t operator()(const Key&v)const{U h=1469598103934665603ULL;for(B c:v){h^=c;h*=1099511628211ULL;}return h;}};
vector<array<int,4>> bottoms(){vector<array<int,4>> ans;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q)for(int z=q+2;z<256;z+=2)if((z^p)>z&&(z^q)>z&&(z^p^q)>z)ans.push_back({1,p,q,z});assert(ans.size()==11811);return ans;}
struct Rep {int b,h,k;};
vector<Rep> exact(const Key&k){int n=k.size(),T[16];for(int j=0;j<n;j++)T[j]=inv[k[j]];uint16_t pat[256]={};vector<Rep> out;for(int h=1;h<256;h++){for(int j=0;j<n;j++)pat[h]|=trace[h][T[j]]<<j;if(!pat[h])out.push_back({0,h,0});}
 for(int i=0;i<43;i++){int b=planeReps[i],bT[16];for(int j=0;j<n;j++)bT[j]=mul[b][T[j]];for(int h=1;h<256;h++){uint16_t p=pat[h],q=pat[mul[b][h]];if(p&~q)continue;int piv[8]={};bool ok=true;for(int j=0;j<n;j++){int lhs=((p>>j)&1?0:bT[j])^((q>>j)&1?T[j]:0),row=lhs|(((p>>j)&1)<<8);while(row&255){int b=31-__builtin_clz(row&255);if(!piv[b]){piv[b]=row;row=0;break;}row^=piv[b];}if(row){ok=false;break;}}if(!ok)continue;
 for(int z=1;z<256;z++)if(z!=h){bool yes=true;for(int v:piv)if(v&&trace[z][v&255]!=(v>>8)){yes=false;break;}if(yes)out.push_back({b,h,z});}}
 }return out;}

using Mat=uint64_t;
struct RR{int b,h,k;Mat mat;};
static Mat scal[256],rankOne[256][256];
Mat scaleOut(Mat R,int c){Mat ans=0;for(int j=0;j<8;j++)ans|=(Mat)mul[(R>>(8*j))&255][c]<<(8*j);return ans;}
int matapply(Mat R,int t){int y=0;while(t){int j=__builtin_ctz(t);y^=(R>>(8*j))&255;t&=t-1;}return y;}
Mat compose(Mat R,int c){Mat ans=0;for(int j=0;j<8;j++)ans|=(Mat)matapply(R,mul[c][1<<j])<<(8*j);return ans;}
Mat conjugate(Mat R,int c){return scaleOut(compose(R,inv[c]),c);}
int matrank(Mat R){int base[8]={},d=0;while(R){int x=R&255;R>>=8;while(x){int j=31-__builtin_clz(x);if(base[j])x^=base[j];else{base[j]=x;d++;break;}}}return d;}
void precomp(){init2();for(int c=0;c<256;c++){for(int j=0;j<8;j++)scal[c]|=(Mat)mul[c][1<<j]<<(8*j);for(int h=0;h<256;h++){Mat r=0;for(int j=0;j<8;j++)if(trace[h][1<<j])r|=(Mat)c<<(8*j);rankOne[c][h]=r;}}}
Mat mat(int b,int h,int k){return rankOne[1][h]^rankOne[b][k];}
// All representatives of actual nonzero rank<=2 operators modulo scalar conjugation.
struct Candidates{vector<RR> norm;vector<Mat> actual;};
static vector<Candidates> ops[256];
unordered_map<Key,vector<Rep>,Hash> exactCache;
pair<Key,int> canon2(const vector<B>&C){Key best(C.size(),255);int d=0;for(int x:C){Key k;for(int y:C)k.push_back(mul[inv[x]][y]);sort(k.begin(),k.end());if(k<best){best=k;d=x;}}assert(d);return {best,d};}
void prepops(int a){prepare(a);for(int p=2;p<256;p+=2){auto&R=rows[p];ops[p].clear();if(R.S.size()!=16)continue;ops[p].resize(R.reps.size());for(int f=1;f<(int)R.reps.size();f++){auto [key,d]=canon2(R.local[f].xs);auto it=exactCache.find(key);if(it==exactCache.end())it=exactCache.emplace(key,exact(key)).first;auto &C=ops[p][f];for(auto rep:it->second){int b=rep.b,h=mul[rep.h][d],k=mul[rep.k][d];Mat R=mat(b,h,k);assert(matrank(R)==(b?2:1));for(int x:rows[p].local[f].xs)assert(matrank(R^scal[x])==8);C.norm.push_back({b,h,k,R});for(int c=1;c<256;c++)C.actual.push_back(conjugate(R,c));}sort(C.actual.begin(),C.actual.end());C.actual.erase(unique(C.actual.begin(),C.actual.end()),C.actual.end());}}}
bool invertible(int r,int f,Mat A,Mat B){Mat C=A^scaleOut(B,r);for(int s:rows[r].S){if(matrank(C^scal[f^s])!=8)return false;}return true;}
// If the sum of two rank-2 maps has rank <=2, their image planes or row planes meet.
// With both pairs disjoint the sum has rank 4. A rank-1 map needs no filter.
template<class F> void relatives(const RR&A,const RR&B,F fun){if(!A.b||!B.b){for(int c=1;c<256;c++)fun(c);return;}int a[3]={1,A.b,1^A.b},b[3]={1,B.b,1^B.b};int h[3]={A.h,A.k,A.h^A.k},k[3]={B.h,B.k,B.h^B.k};bool used[256]={};auto add=[&](int c){if(!used[c]){used[c]=true;fun(c);}};for(int x:a)for(int y:b)add(mul[x][inv[y]]);for(int u:h)for(int v:k)add(mul[v][inv[u]]);}
struct Counts{uint64_t T=0,scalar=0,pairs=0,rel=0,local=0,cross=0,leaves=0;};
void prefixes(int a,int beginidx,int endidx,const char* path){prepops(a);uint64_t covered=0;for(auto P:bottoms()){int v[8]={};for(int i=1;i<8;i++)v[i]=((i&1)?P[1]:0)^((i&2)?P[2]:0)^((i&4)?P[3]:0);bool ok=false;for(int i=1;i<8;i++)for(int j=i+1;j<8;j++)if((i^j)>j&&rows[v[i]].S.size()==16&&rows[v[j]].S.size()==16&&rows[v[i^j]].S.size()==16)ok=true;assert(ok);covered++;}assert(covered==11811);FILE*out=fopen(path,"w");assert(out);Counts n;int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<beginidx||tid>=endidx)continue;if(rows[p].S.size()!=16||rows[q].S.size()!=16||rows[p^q].S.size()!=16)continue;n.T++;auto&A=rows[p],&Brow=rows[q],&C=rows[p^q];int r[4],k=0;for(int ep=0;ep<2;ep++)for(int eq=0;eq<2;eq++)r[k++]=mul[p^ep][inv[q^eq]];
 for(int fi=1;fi<(int)A.reps.size();fi++){int f=A.reps[fi];auto&L=ops[p][fi].norm;if(L.empty())continue;for(int g=0;g<256;g++)if(emod[g]==g){int j=Brow.cls[g],l=C.cls[f^g];if(!j||!l)continue;auto&N=ops[q][j].norm;auto&O=ops[p^q][l].actual;if(N.empty()||O.empty())continue;bool ok=true;int z[4];for(int i=0;i<4;i++){z[i]=f^mul[r[i]][g];if(!rows[r[i]].cls[z[i]]){ok=false;break;}}if(!ok)continue;n.scalar++;
 for(auto&rp:L)for(auto&rq:N){n.pairs++;relatives(rp,rq,[&](int c){n.rel++;Mat b=conjugate(rq.mat,c);if(!binary_search(O.begin(),O.end(),rp.mat^b))return;n.local++;for(int i=0;i<4;i++)if(!invertible(r[i],z[i],rp.mat,b))return;n.cross++;fprintf(out,"%d %d %d %d %d %llu %llu\n",a,p,q,f,g,(unsigned long long)rp.mat,(unsigned long long)b);n.leaves++;});}
 }}
 }assert(tid==2666);fclose(out);printf("NC_PREFIX %d %d %d T %llu scalar %llu normpairs %llu relatives %llu local %llu cross %llu leaves %llu\n",a,beginidx,endidx,(unsigned long long)n.T,(unsigned long long)n.scalar,(unsigned long long)n.pairs,(unsigned long long)n.rel,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
void extendRank2(const char* infile,const char* outfile){
 FILE* fin=fopen(infile,"r"),*out=fopen(outfile,"w");assert(fin&&out);
 int a,p,q,f,g,oldA=-1;unsigned long long aa,bb;uint64_t inputs=0,spaces=0,scalar=0,wtests=0,rankok=0,leaves=0;
 while(fscanf(fin,"%d%d%d%d%d%llu%llu",&a,&p,&q,&f,&g,&aa,&bb)==7){
  inputs++;if(a!=oldA){prepops(a);oldA=a;}
  Mat A=aa,B=bb;assert(A&&B&&(A^B));
  int t[8]={};for(int i=0;i<8;i++)t[i]=((i&1)?1:0)^((i&2)?p:0)^((i&4)?q:0);
  int count=0;
  for(int z0=1;z0<256;z0++){
   bool least=true;for(int x:t)if((z0^x)<z0){least=false;break;}if(!least)continue;
   spaces++;count++;int z=256;
   for(int x:t){int k=z0^x;if(!(k&1)&&rows[k].S.size()==16)z=min(z,k);}assert(z<256);
   int P[16]={};for(int i=0;i<16;i++)P[i]=t[i&7]^((i&8)?z:0);
   for(int h=0;h<256;h++)if(emod[h]==h){
    int F[16]={};for(int i=0;i<16;i++)F[i]=((i&2)?f:0)^((i&4)?g:0)^((i&8)?h:0);
    struct Pair{int i,j,r,x;};vector<Pair> edges;bool good=true;
    for(int i=1;i<16&&good;i++)for(int j=i+1;j<16;j++)if((i^j)>j&&(i&8||j&8)){
     int r=mul[P[i]][inv[P[j]]],x=F[i]^mul[r][F[j]];if(!rows[r].cls[x]){good=false;break;}
     edges.push_back({i,j,r,x});
    }
    if(!good)continue;assert(edges.size()==28);scalar++;
    for(Mat C:ops[z][rows[z].cls[h]].actual){wtests++;bool ok=true;
     for(Mat D:{C,C^A,C^B,C^A^B})if(!D||matrank(D)>2){ok=false;break;}if(!ok)continue;rankok++;
     Mat G[16]={};for(int i=0;i<16;i++)G[i]=((i&2)?A:0)^((i&4)?B:0)^((i&8)?C:0);
     for(auto e:edges)if(!invertible(e.r,e.x,G[e.i],G[e.j])){ok=false;break;}
     if(!ok)continue;leaves++;fprintf(out,"%d %d %d %d %d %d %d %llu %llu %llu\n",a,p,q,z,f,g,h,aa,bb,(unsigned long long)C);
    }
   }
  }assert(count==31);
 }
 assert(feof(fin));fclose(fin);fclose(out);printf("EXTEND_RANK2 inputs %llu spaces %llu scalar %llu candidates %llu rankok %llu leaves %llu\n",(unsigned long long)inputs,(unsigned long long)spaces,(unsigned long long)scalar,(unsigned long long)wtests,(unsigned long long)rankok,(unsigned long long)leaves);
}
int main(int argc,char**argv){precomp();auto top=topclasses();if(argc==4&&string(argv[1])=="extend"){extendRank2(argv[2],argv[3]);return 0;}if(argc!=5)return 2;int i=atoi(argv[1]);assert(i>=0&&i<8);prefixes(top[i],atoi(argv[2]),atoi(argv[3]),argv[4]);return 0;}
