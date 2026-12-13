// Reuse exact endpoint factorization with raw, not deletion-quartic, masks.
#define main combined_terminal_main
#include "ConstantRowTerminal41.cpp"
#undef main
using Eq=array<int,25>;
Eq evals[N];vector<int> Kmask;vector<array<int,3>> good;int inv5[5]={0,1,3,2,4};
void initP(){
 for(int a=0;a<N;++a){int n=0;for(int i=0;i<4;++i)for(int j=i;j<4;++j)for(int k=j;k<4;++k)evals[a][n++]=v[a][i]*v[a][j]*v[a][k]%5;for(int i=0;i<4;++i)evals[a][n++]=v[a][i];assert(n==24);}
 for(int m=0;m<4096;++m){int t=0;for(int i=0;i<12;++i)if(m>>i&1)t^=i+4;if(!t)Kmask.push_back(m);}assert(Kmask.size()==256);
 for(int i=0;i<12;++i)for(int j=i+1;j<12;++j)for(int k=j+1;k<12;++k)if((i/4==j/4&&j/4==k/4)||((i+4)^(j+4)^(k+4))==0)good.push_back({i,j,k});assert(good.size()==28);
}
struct L24{array<Eq,24>a{};bool add(Eq r){for(int i=0;i<24;++i){int u=r[i];if(!u)continue;if(!a[i][i]){for(int j=i;j<25;++j)r[j]=r[j]*inv5[u]%5;a[i]=r;return true;}for(int j=i;j<25;++j)r[j]=(r[j]+25-u*a[i][j])%5;}return !r[24];}};
Vec puncture(A y,int g,const Vec&domain){
 y[g]=0;int t=0;for(int a:y)t=sumv[t][a];int h=scale[3][t];array<int,256>A{};
 for(int i=0;i<256;++i){int s=0;for(int b=0;b<12;++b)if(Kmask[i]>>b&1)s=sumv[s][y[b]];A[i]=sumv[h][neg[s]];}
 Vec out;for(int a:domain){L24 r;bool ok=true;array<int,N>seen;seen.fill(-1);for(int i=0;i<256;++i){int p=sumv[A[i]][scale[3-(Kmask[i]>>g&1)][a]];int b=i==0?1:i==255?4:0;if(seen[p]>=0){if(seen[p]!=b){ok=false;break;}continue;}seen[p]=b;auto w=evals[p];w[24]=b;if(!r.add(w)){ok=false;break;}}if(ok)out.push_back(a);}return out;
}
int huge(const Row&r){int g=-1;for(int h=0;h<12;++h)if(r.ds[h].size()==501){assert(g==-1);g=h;}return g;}
void geometry(const Row&r,int g){assert(g>=8&&r.y[g]==125);for(int h=0;h<12;++h)if(h!=g){assert(r.y[h]<125);if(h>=8)assert(count_if(r.ds[h].begin(),r.ds[h].end(),[](int a){return a<125;})<=2);}}
long long exteriorProfiles=0,exteriorConsistent=0,exterior4=0,exterior5=0;
void oneExterior(const Row&r,int id,int g){
 geometry(r,g);vector<int>ys,cap;for(int h=0;h<12;++h)if(h!=g){auto it=find(ys.begin(),ys.end(),r.y[h]);if(it==ys.end()){ys.push_back(r.y[h]);cap.push_back(3);}else cap[it-ys.begin()]=2;}
 vector<int> m(ys.size());int myp=0,myc=0;
 auto rec=[&](auto&&self,int i,int d,Pol B)->void{
  if(d>12)return;
  if(i==(int)ys.size()){
   int k=13-d;if(k<1||k>5)return;++exteriorProfiles;++myp;
   Lin lin(d+3);for(auto t:good){Pol Q=B;int dd=d;for(int h:t)Q=mulLin(Q,dd++,r.y[h]);if(!lin.add(Q,3))return;}
   ++exteriorConsistent;++myc;assert(k==4||k==5);if(k==4)++exterior4;else ++exterior5;
   Lin cov(11);for(auto t:good){bool hit=find(t.begin(),t.end(),g)!=t.end();if((k==4&&!hit)||(k==5&&hit))continue;Pol Q=B;int dd=d;for(int h:t)if(h!=g)Q=mulLin(Q,dd++,r.y[h]);assert(dd==11);assert(cov.add(Q,0));}
   assert(cov.piv.size()==3);return;
  }
  auto p=B;int y=ys[i];for(int k=0;k<=cap[i];k++){m[i]=k;self(self,i+1,d+k,p);p=mulLin(p,d+k,y);}
 };rec(rec,0,0,one());cerr<<"EXTERIOR "<<id<<" profiles "<<myp<<" consistent "<<myc<<'\n';assert(myp==314&&myc==7);
}
void total(const Stats&st,int maxbig){cerr<<"TOTAL orientations "<<st.orient<<" localcalls "<<st.localcalls<<" emits "<<st.emits<<" localunique "<<st.localunique<<" planar "<<st.planar<<" halfsize "<<st.halfsize<<" profiles "<<st.profiles<<" active "<<st.active<<" consistent "<<st.consistent<<" joins "<<st.joins<<" firstpass "<<st.firstpass<<" fullpass "<<st.fullpass<<" maxbig "<<maxbig<<'\n';}
int main(int argc,char**argv){
 assert(argc>=4);init();initGeom();initP();auto rows=read(argv[2],argv[3]);vector<int>large;for(int i=0;i<522;++i)if(huge(rows[i])>=0)large.push_back(i);assert((large==vector<int>{31,77,81,131}));string mode=argv[1];
 if(mode=="exterior"){for(int i:large)oneExterior(rows[i],i,huge(rows[i]));cerr<<"EXTERIOR TOTAL "<<exteriorProfiles<<' '<<exteriorConsistent<<' '<<exterior4<<' '<<exterior5<<'\n';assert(exteriorProfiles==1256&&exteriorConsistent==28&&exterior4==4&&exterior5==24);return 0;}
 Stats st;assert(argc>=6);int lo=atoi(argv[4]),hi=atoi(argv[5]);int maxbig=0;
 if(mode=="ordinary"){
  assert(0<=lo&&lo<=hi&&hi<=522);for(int i=lo;i<hi;++i)if(huge(rows[i])<0)for(int o=i<31?0:2;o<3;++o)if(argc<=6||o==atoi(argv[6]))solve(orient(rows[i],o),i,o,st);
 }else{
  assert(mode=="marked"&&0<=lo&&lo<=hi&&hi<=98);int count=0;
  for(int i:large){auto&r=rows[i];int g=huge(r);geometry(r,g);int n=0;
   for(int h=8;h<12;++h)if(h!=g)for(int x:r.ds[h])if(x>=125&&x!=r.y[h]){
    bool edge=false;for(int a:r.ds[h])if(r.masks[sumv[x][a]]&(1<<h))edge=true;if(!edge)continue;
    int id=count++;++n;if(id<lo||id>=hi)continue;A y=r.y;y[h]=x;Row q=r;q.marked_g=h;q.marked_x=x;
    for(int k=8;k<12;++k){auto d=r.ds[k];if(k!=h)d=puncture(y,k,d);assert(find(d.begin(),d.end(),r.y[k])!=d.end());if(k==g){maxbig=max(maxbig,int(d.size()));assert(d.size()<=14);d.erase(remove_if(d.begin(),d.end(),[](int a){return a<125;}),d.end());}q.ds[k]=d;}
    solve(q,id,2,st);cerr<<"MARK "<<id<<' '<<i<<' '<<g<<' '<<h<<' '<<x<<'\n';
   }cerr<<"case "<<i<<" marked "<<n<<'\n';
  }assert(count==98);
 }
 total(st,maxbig);return st.fullpass!=0;
}
