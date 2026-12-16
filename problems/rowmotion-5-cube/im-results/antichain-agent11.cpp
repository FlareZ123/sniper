#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <thread>
#include <vector>
using U=__uint128_t; using u64=uint64_t;
struct Pt{int x,y,z;};
int n,N; U ALL,NOT0[3],INC[125],DOWN[125]; Pt pts[125];
std::vector<U> tab[8]; int chunks; int perm[6][125],rev[125];
int pop(U &a){u64 l=(u64)a;int i=l?__builtin_ctzll(l):64+__builtin_ctzll((u64)(a>>64));a&=a-1;return i;}
U bit(int i){return (U(1)<<i);} bool le(Pt a,Pt b){return a.x<=b.x&&a.y<=b.y&&a.z<=b.z;}
int idx(int x,int y,int z){return x+n*y+n*n*z;}
void init(int nn){n=nn;N=n*n*n;ALL=bit(N)-1;chunks=(N+15)/16;
 for(int i=0;i<N;i++){pts[i]={i%n,(i/n)%n,i/(n*n)};auto p=pts[i];if(p.x)NOT0[0]|=bit(i);if(p.y)NOT0[1]|=bit(i);if(p.z)NOT0[2]|=bit(i);rev[i]=N-1-i;}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){if(le(pts[j],pts[i]))DOWN[i]|=bit(j);if(!le(pts[i],pts[j])&&!le(pts[j],pts[i]))INC[i]|=bit(j);}
 for(int k=0;k<chunks;k++){tab[k].resize(65536);for(int j=1;j<65536;j++){int b=__builtin_ctz(j),i=16*k+b;tab[k][j]=tab[k][j&(j-1)]|(i<N?DOWN[i]:U(0));}}
 std::array<int,3> a={0,1,2};int k=0;do{for(int i=0;i<N;i++){int b[]={pts[i].x,pts[i].y,pts[i].z};perm[k][i]=idx(b[a[0]],b[a[1]],b[a[2]]);}k++;}while(std::next_permutation(a.begin(),a.end()));assert(k==6);
}
inline U down(U a){U b=0;for(int k=0;k<chunks;k++){b|=tab[k][(uint16_t)a];a>>=16;}return b;}
inline U row(U a){U c=ALL^down(a);return c&~((c<<1)&NOT0[0])&~((c<<n)&NOT0[1])&~((c<<(n*n))&NOT0[2]);}
U direct(U a){U b=0,c=0;for(int j=0;j<N;j++)for(U s=a;s;){int i=pop(s);if(le(pts[j],pts[i])){b|=bit(j);break;}}
 for(int i=0;i<N;i++)if(!(b&bit(i))){bool min=true;for(int j=0;j<N;j++)if(j!=i&&!(b&bit(j))&&le(pts[j],pts[i])){min=false;break;}if(min)c|=bit(i);}return c;}
U transform(U a,const int *p){U b=0;while(a)b|=bit(p[pop(a)]);return b;}
struct Stat{u64 seeds=0,reps=0;std::array<u64,13> stab{};std::array<u64,12> fixed{};};
struct Local{std::map<int,Stat> hist;u64 seeds=0,steps=0;std::vector<U> longreps;};
void process(U a,Local &out,bool check,bool symmetry){
 if(check)assert(row(a)==direct(a));
 U b=row(a),mn=std::min(a,b);int period=1;
 while(b!=a){b=row(b);mn=std::min(mn,b);++period;assert(period<=267227532);}
 out.seeds++;out.steps+=period;Stat &s=out.hist[period];s.seeds++;
 if(a==mn){s.reps++;if(period>=100)out.longreps.push_back(a);
  if(symmetry){U dual=transform(row(a),rev);std::array<U,12> target;for(int g=0;g<6;g++){target[g]=transform(a,perm[g]);target[g+6]=transform(dual,perm[g]);}
   unsigned mask=0;U v=a;do{for(int g=0;g<12;g++)if(target[g]==v)mask|=1u<<g;v=row(v);}while(v!=a);
   int k=__builtin_popcount(mask);assert(k>0&&12%k==0&&(mask&1));s.stab[k]++;for(int g=0;g<12;g++)if(mask>>g&1)s.fixed[g]++;
  }
 }
}
struct Job{U a,can;};
void enumerate(U a,U can,Local &out,bool check,bool sym){process(a,out,check,sym);while(can){int i=pop(can);enumerate(a|bit(i),can&INC[i],out,check,sym);}}
std::string hex(U a){std::ostringstream o;o<<std::hex<<std::setw(16)<<std::setfill('0')<<(u64)(a>>64)<<std::setw(16)<<(u64)a;return o.str();}
int main(int argc,char **argv){if(argc<2){std::cerr<<"usage: n [shard] [shards] [threads] [symmetry=1]\n";return 1;}int nn=atoi(argv[1]);assert(nn>=1&&nn<=5);init(nn);int shard=argc>2?atoi(argv[2]):0,shards=argc>3?atoi(argv[3]):1,threads=argc>4?atoi(argv[4]):4;bool sym=argc>5?atoi(argv[5]):true;assert(shard>=0&&shard<shards&&threads>0);
 std::vector<Job> jobs={{0,0}};for(int i=0;i<N;i++){jobs.push_back({bit(i),0});U can=INC[i]&~(bit(i+1)-1);while(can){int j=pop(can);jobs.push_back({bit(i)|bit(j),can&INC[j]});}}
 std::vector<Job> work;for(size_t i=shard;i<jobs.size();i+=shards)work.push_back(jobs[i]);
 std::vector<Local> res(threads);std::atomic<size_t> next{0};std::vector<std::thread> pool;auto start=std::chrono::steady_clock::now();for(int k=0;k<threads;k++)pool.emplace_back([&,k]{for(;;){size_t i=next.fetch_add(1);if(i>=work.size())break;enumerate(work[i].a,work[i].can,res[k],n<=4,sym);}});for(auto &th:pool)th.join();
 Local tot;for(auto &a:res){tot.seeds+=a.seeds;tot.steps+=a.steps;tot.longreps.insert(tot.longreps.end(),a.longreps.begin(),a.longreps.end());for(auto &[p,s]:a.hist){auto &t=tot.hist[p];t.seeds+=s.seeds;t.reps+=s.reps;for(int k=0;k<=12;k++)t.stab[k]+=s.stab[k];for(int g=0;g<12;g++)t.fixed[g]+=s.fixed[g];}}
 std::cout<<"N "<<n<<" shard "<<shard<<" of "<<shards<<" jobs "<<work.size()<<" / "<<jobs.size()<<" seeds "<<tot.seeds<<" transitions "<<tot.steps<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
 for(auto &[p,s]:tot.hist){std::cout<<"period "<<p<<" seeds "<<s.seeds<<" reps "<<s.reps<<" stab";for(int k=1;k<=12;k++)std::cout<<" "<<s.stab[k];std::cout<<" fixed";for(auto f:s.fixed)std::cout<<" "<<f;std::cout<<"\n";}
 std::sort(tot.longreps.begin(),tot.longreps.end());for(U a:tot.longreps)std::cout<<"long "<<hex(a)<<"\n";
}
