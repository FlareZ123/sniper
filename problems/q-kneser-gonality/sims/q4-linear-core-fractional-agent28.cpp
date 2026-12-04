// Exact projective row and modular noncompletion checker for linear Q4 cores.
#define main old_extension_main
#include "q4-linear-core-extension-agent28.cpp"
#undef main
#include <set>
using Profile=array<uint8_t,341>;
struct Incidence {
 vector<Profile> profiles;
 vector<vector<int>> incidence;
 int total=0;
 Incidence(const vector<array<int,5>>&cand):incidence(341*5){
  int line[1024][16]; memset(line,-1,sizeof(line));
  int rows=0;
  for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
   int v=(1<<(2*k))+x, n=0;
   for(int z=0;z<1024;z++){
    int c=ev[v].q[z];if(!c||line[v][c]>=0)continue;
    for(int s=1;s<4;s++){int d=ev[v].q[sm[s][z]];assert(d>0&&line[v][d]<0);line[v][d]=n;}n++;
   }
   assert(n==5);for(int c=1;c<16;c++)assert(line[v][c]>=0&&line[v][c]<5);
   rows+=n;
  }
  assert(rows==1705);
  set<Profile> unique;
  for(const auto&A:cand){
   Profile p{};int i=0;
   for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
    int z=A[k];for(int j=0;j<k;j++)z^=sm[(x>>(2*j))&3][A[j]];
    int v=(1<<(2*k))+x,c=ev[v].q[z];assert(c>0);p[i++]=line[v][c];
   }
   assert(i==341);unique.insert(p);
  }
  profiles.assign(unique.begin(),unique.end());total=cand.size();
  for(int j=0;j<(int)profiles.size();j++)for(int i=0;i<341;i++)incidence[5*i+profiles[j][i]].push_back(j);
 }
 int missing()const{int n=0;for(auto&r:incidence)n+=r.empty();return n;}
 // Full column rank of the augmented [A|1] over F2 proves inconsistency over Q.
 int rank2()const{
  const int n=profiles.size()+1,W=(n+63)/64;vector<vector<u64>> piv(n);int rank=0;
  for(const auto&inc:incidence){vector<u64> row(W);for(int j:inc)row[j/64]|=1ULL<<(j%64);row[(n-1)/64]|=1ULL<<((n-1)%64);
   for(int w=0;w<W;w++)while(row[w]){int k=w*64+countr_zero(row[w]);if(piv[k].empty()){piv[k]=move(row);rank++;goto next;}for(int l=w;l<W;l++)row[l]^=piv[k][l];}
   next:;if(rank==n)return rank;
  }return rank;
 }
};
// Return rank and index of first inconsistent row. All arithmetic is mod prime P.
// A modular contradiction excludes integer completions whenever P does not divide 192.
template<int P> pair<int,int> modtest(const vector<vector<int>>&inc,int n,int rhs){
 vector<array<vector<uint8_t>,P>> piv(n);vector<uint8_t> row(n+1);int rank=0;
 for(int rid=0;rid<(int)inc.size();rid++){
  fill(row.begin(),row.end(),0);for(int j:inc[rid])row[j]=1;row[n]=rhs%P;
  bool inserted=false;
  for(int k=0;k<n;k++){
   int a=row[k];if(!a)continue;
   if(piv[k][1].empty()){
    int inv=1;while(a*inv%P!=1)inv++;
    for(int s=1;s<P;s++){auto &v=piv[k][s];v.resize(n+1-k);for(int l=k;l<=n;l++)v[l-k]=(P-row[l]*inv*s%P)%P;}
    rank++;inserted=true;break;
   }
   const auto &v=piv[k][a];for(int l=k;l<=n;l++){int z=row[l]+v[l-k];row[l]=z>=P?z-P:z;}
   assert(row[k]==0);
  }
  if(!inserted&&row[n])return {rank,rid};
 }
 return {rank,-1};
}
void selftest(){
 vector<vector<int>> a={{0,1},{0,2},{1,2}};
 auto t=modtest<5>(a,3,192);assert(t.second<0&&t.first==3);
 a.push_back({0});t=modtest<5>(a,3,192);assert(t.second==3&&t.first==3);
 vector<vector<int>> b={{0,1},{0,1},{2},{0,1,2}};
 t=modtest<5>(b,3,192);assert(t.second==3&&t.first==2);
}
void check_case(int id){
 assert(core_ok());prepare();memset(nodes,0,sizeof(nodes));solutions=0;candidates.clear();stop_mode=0;
 int fchoices[5]={1,4,5,9,13};array<int,5> counts{};int n=0;
 auto start=chrono::steady_clock::now();
 for(int i=0;i<5;i++){search(fchoices[i]);counts[i]=int(candidates.size())-n;n=candidates.size();if(counts[i]==0){printf("CASE %d empty_fibre=%d counts=%d,%d,%d,%d,%d time=%.3f\n",id,i,counts[0],counts[1],counts[2],counts[3],counts[4],chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);return;}}
 Incidence I(candidates);int p=I.profiles.size();int holes=I.missing();
 printf("CASE %d counts=%d,%d,%d,%d,%d candidates=%d profiles=%d holes=%d",id,counts[0],counts[1],counts[2],counts[3],counts[4],n,p,holes);
 if(holes)printf(" verdict=HOLE");
 else{
  int rank=I.rank2();printf(" rank2=%d",rank);
  if(rank==p+1)printf(" verdict=REAL_INCONSISTENT");
  else{auto [r5,i5]=modtest<5>(I.incidence,p,192);printf(" rank5=%d first5=%d",r5,i5);if(i5>=0)printf(" verdict=%s",r5==p?"REAL_INCONSISTENT":"MOD5_INCONSISTENT");
    else{auto[r7,i7]=modtest<7>(I.incidence,p,192);printf(" rank7=%d first7=%d",r7,i7);if(i7>=0)printf(" verdict=%s",r7==p?"REAL_INCONSISTENT":"MOD7_INCONSISTENT");
    else{auto[r11,i11]=modtest<11>(I.incidence,p,192);printf(" rank11=%d first11=%d",r11,i11);if(i11>=0)printf(" verdict=%s",r11==p?"REAL_INCONSISTENT":"MOD11_INCONSISTENT");else printf(" verdict=UNRESOLVED");}}
  }
 }
 printf(" time=%.3f\n",chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
}
int main(int argc,char**argv){
 selftest();U[0]=1;U[1]=2;U[2]=4;init();init_hyper();
 if(argc==2&&string(argv[1])=="example"){
  int b[3][3]={{36,47,38},{20,4,6},{46,41,0}};memcpy(B,b,sizeof(B));check_case(-1);return 0;
 }
 if(argc!=3){fprintf(stderr,"usage lo hi < reps.txt (or example)\n");return 2;}
 int lo=atoi(argv[1]),hi=atoi(argv[2]),id=0;array<int,5> t;int n=0;
 while(scanf("%d%d%d%d%d",&t[0],&t[1],&t[2],&t[3],&t[4])==5){if(id>=lo&&id<hi){coeff_to_B(t);check_case(id);n++;}id++;}
 printf("SUMMARY lo=%d hi=%d total=%d checked=%d\n",lo,hi,id,n);assert(id==6922&&n==hi-lo);
}
