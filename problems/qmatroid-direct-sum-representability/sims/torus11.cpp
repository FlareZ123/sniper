/* Structured rational norm-one torus power search for four height-two blocks.
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 torus11.cpp -o torus11
   ./torus11 maxExponent maxRationalRank points seed [fixedPatternIndex]
   Exact rational kernel check, sampled irreducible degree-11 specializations. */
#define main genus2_full_unused_main
#include "genus2_full.cpp"
#undef main
#include "field11_25.hpp"
struct Pattern{array<int,4> e;vector<W> K,S;int rank;};
vector<Pattern> patterns(int lim,int maxrank,int delta){vector<Pattern> out;map<int,int> stats;for(int b=2;b<=lim;b++)for(int c=b+1;c<=lim;c++)for(int d=c+1;d<=lim;d++){array<int,4> e={1,b,c,d};int sums[16]={};set<int> distinct;for(int t=0;t<16;t++){for(int i=0;i<4;i++)if(t>>i&1)sums[t]+=e[i];distinct.insert(sums[t]);}if((int)distinct.size()>maxrank)continue;int pos[16];for(int t=0;t<16;t++)pos[t]=distance(distinct.begin(),distinct.find(sums[t]));Map m;vector<W> S{0};bool ok=true;for(int s=0;s<16;s++){int n=__builtin_popcount(s),coef=1;for(int i=0;i<(n+1)/2;i++)coef=coef*iv[delta]%Q;W z=0;for(int t=0;t<16;t++){int sg=__builtin_popcount(s&~t)&1?Q-coef:coef;z=add(z,sc(mon(pos[t]),sg));}size_t k=m.ker.size();m.insert(n&1?P{0,z}:P{z,0},mon(s));if(m.ker.size()>k&&!addgood(S,m.ker.back())){ok=false;break;}}if(!ok)continue;assert(m.rank==(int)distinct.size());stats[m.rank]++;out.push_back({e,m.ker,S,m.rank});}cerr<<"PATTERNS lim="<<lim<<" rankmax="<<maxrank<<" good="<<out.size()<<" ranks=";for(auto [k,v]:stats)cerr<<k<<":"<<v<<",";cerr<<"\n";return out;}
int main(int argc,char**argv){setup();assert(argc>=5);int lim=atoi(argv[1]),rmax=atoi(argv[2]);U count=stoull(argv[3]),seed=stoull(argv[4]);int delta=0;for(int i=2;i<Q;i++)if(!FG::F.root[1][0][Q-i]){delta=i;break;}assert(delta);auto pat=patterns(lim,rmax,delta);if(argc>5){int k=atoi(argv[5]);assert(k>=0&&k<(int)pat.size());pat={pat[k]};}for(int k=0;k<(int)pat.size()&&k<20;k++){cerr<<"PAT "<<k<<" ";for(int e:pat[k].e)cerr<<e<<",";cerr<<" rank="<<pat[k].rank<<"\n";}atomic<U> done(0),win(0),drop(0),maxn(0);double st=omp_get_wtime();
#pragma omp parallel
 {mt19937_64 rng(seed+31415927*omp_get_thread_num());
#pragma omp for schedule(static)
 for(U it=0;it<count;it++){Field F{pack(rng()%qp(11))};while(!F.irr())F.f=pack(rng()%qp(11));vector<pair<W,W>> AB(lim+1);AB[0]={1,0};for(int i=1;i<=lim;i++){auto [a,b]=AB[i-1];AB[i]={add(F.mx(a),sc(b,delta)),add(a,F.mx(b))};}for(auto &p:pat){W a[4],b[4];bool ok=true;for(int i=0;i<4;i++){tie(a[i],b[i])=AB[p.e[i]];if(!a[i]||!b[i])ok=false;}if(!ok){drop++;continue;}W A[4],B[4];for(int i=0;i<4;i++){A[i]=F.mm(i&1?b[0]:a[0],i&2?b[1]:a[1]);B[i]=F.mm(i&1?b[2]:a[2],i&2?b[3]:a[3]);}SmallMap M;for(int i=0;i<16;i++)M.insert(F.mm(A[i&3],B[i>>2]),mon(i));TensorMap TM;for(W k:p.K)TM.insert(k);auto S=p.S;U n=0;for(W k:M.ker){W v=TM.reduce(k);if(!v)continue;TM.insert(v);for(W z:S){n++;if(real(add(z,v))){ok=false;break;}}if(!ok)break;int nn=S.size();S.resize(Q*nn);for(int c=1;c<Q;c++){W z=sc(v,c);for(int j=0;j<nn;j++)S[c*nn+j]=add(S[j],z);}}U old=maxn.load();while(n>old&&!maxn.compare_exchange_weak(old,n)){}if(ok){win++;
#pragma omp critical
 {cout<<"WIN f="<<code(F.f)<<" e=";for(int x:p.e)cout<<x<<",";cout<<" values=";for(int i=0;i<4;i++)cout<<code(a[i])<<","<<code(b[i])<<",";cout<<" K=";for(W z:M.ker)cout<<code(z)<<",";cout<<endl;}}}U d=++done;if(d%10000==0){
#pragma omp critical
 {cerr<<"PROGRESS points="<<d<<" trials="<<d*pat.size()<<" wins="<<win<<" maxchecks="<<maxn<<" drops="<<drop<<" seconds="<<omp_get_wtime()-st<<"\n";}}}}
 cerr<<"DONE points="<<done<<" trials="<<done*pat.size()<<" wins="<<win<<" maxchecks="<<maxn<<" drops="<<drop<<" seconds="<<omp_get_wtime()-st<<"\n";}
