// A50: exact extension of A4's signed modular support census.
// g++ -std=c++20 -O3 -march=native -fopenmp mod3_next.cpp -o mod3_next
// OMP_NUM_THREADS=4 ./mod3_next 17 [cache-directory]
// Supports budgets 16..19, smaller parity support <=9. e=0 treated analytically.
#include <array>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <bit>
#include <cassert>
#include <chrono>
#include <string>
#include <filesystem>
#include <omp.h>
using namespace std;
using U=__uint128_t;
int dist[256][256];
array<int,128> even,odd;
array<U,256> emask;
array<U,128> omask,cmask;
struct R{U a,b;};
inline R sub(R r,U m,int s){U z=~(r.a|r.b);if(s==1)return {(r.a&~m)|(r.b&m),(r.b&~m)|(z&m)};return {(r.a&~m)|(z&m),(r.b&~m)|(r.a&m)};}
inline int pc(U x){return popcount((uint64_t)x)+popcount((uint64_t)(x>>64));}
inline int first(U x){assert(x);return (uint64_t)x?countr_zero((uint64_t)x):64+countr_zero((uint64_t)(x>>64));}
uint64_t choose(int n,int k){U v=1;for(int j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
int fact[9]={1,1,2,6,24,120,720,5040,40320};
// A4's complete canonical key, generalized to nine even rows. For augmentation,
// optionally require the last-added point to be a min-signature root.
bool canon(const vector<int>& P,uint64_t &best,bool augment=false){
 int n=P.size();assert(n>=1&&n<=9);array<int,9>sig{};int d[9][9];
 for(int i=0;i<n;++i){array<int,5>h{};for(int j=0;j<n;++j){d[i][j]=dist[P[i]][P[j]];assert(d[i][j]%2==0);h[d[i][j]/2]++;}for(int k=0;k<5;k++)sig[i]=10*sig[i]+h[k];}
 int ms=*min_element(sig.begin(),sig.begin()+n);if(augment&&sig[n-1]!=ms)return false;best=~0ULL;
 for(int r=0;r<n;r++)if(sig[r]==ms){array<pair<int,int>,8>L{};int m=0;for(int i=0;i<n;i++)if(i!=r)L[m++]={d[r][i]*100000+sig[i],i};sort(L.begin(),L.begin()+m);
  array<int,8>order{};for(int i=0;i<m;i++)order[i]=L[i].second;array<pair<int,int>,8>groups{};int ng=0;for(int i=0;i<m;){int j=i+1;while(j<m&&L[j].first==L[i].first)j++;groups[ng++]={i,j};i=j;}
  auto go=[&](auto&&self,int g)->void{if(g==ng){array<unsigned char,8>col{};for(int i=0;i<m;i++){int v=P[order[i]]^P[r];for(int j=0;j<8;j++)col[j]|=((v>>j)&1)<<i;}sort(col.begin(),col.end());uint64_t z=0;for(int v:col)z=(z<<8)|v;best=min(best,z);return;}auto[a,b]=groups[g];sort(order.begin()+a,order.begin()+b);do{self(self,g+1);}while(next_permutation(order.begin()+a,order.begin()+b));};go(go,0);
 }return true;
}
vector<int> decode(uint64_t x,int n){array<int,8>col{};for(int j=7;j>=0;j--){col[j]=x&255;x>>=8;}vector<int>P(n);for(int i=1;i<n;i++)for(int j=0;j<8;j++)P[i]|=((col[j]>>(i-1))&1)<<j;return P;}
int stabilizer(const vector<int>&P){int n=P.size(),d[9][9];for(int i=0;i<n;i++)for(int j=0;j<n;j++)d[i][j]=dist[P[i]][P[j]];array<int,8>col{};for(int j=0;j<8;j++)for(int i=0;i<n;i++)col[j]|=((P[i]>>j)&1)<<i;sort(col.begin(),col.end());int mult=1;for(int j=0;j<8;){int k=j+1;while(k<8&&col[k]==col[j])k++;mult*=fact[k-j];j=k;}
 int ans=0;array<int,9>f{};auto go=[&](auto&&self,int i,int used)->void{if(i==n){array<int,8>target{};for(int j=0;j<8;j++)for(int t=0;t<n;t++)target[j]|=(((P[f[t]]^P[f[0]])>>j)&1)<<t;sort(target.begin(),target.end());if(col==target)ans+=mult;return;}for(int j=0;j<n;j++)if(!(used>>j&1)){bool ok=true;for(int l=0;l<i;l++)if(d[i][l]!=d[j][f[l]]){ok=false;break;}if(ok){f[i]=j;self(self,i+1,used|(1<<j));}}};go(go,0,0);assert(ans>0&&128*40320%ans==0);return ans;}
bool possible[20][129][129];
void init(){int e=0,o=0;for(int x=0;x<256;x++){for(int y=0;y<256;y++)dist[x][y]=popcount((unsigned)(x^y));if(popcount((unsigned)x)%2==0)even[e++]=x;else odd[o++]=x;}
 for(int v:even)for(int j=0;j<128;j++)if(dist[v][even[j]]<=2)emask[v]|=U(1)<<j;
 for(int i=0;i<128;i++)for(int j=0;j<128;j++)if(dist[odd[i]][even[j]]==1){omask[i]|=U(1)<<j;cmask[j]|=U(1)<<i;}
 for(int k=0;k<=19;k++)for(int a=0;a<=128;a++)for(int b=0;b<=128-a;b++){if(a+b>8*k)continue;for(int n=0;n<=k;n++)for(int p=0;p+n<=k;p++)if((2*(p-n)-(a-b))%3==0&&2*a+b<=8*(2*p+n)&&a+2*b<=8*(p+2*n))possible[k][a][b]=true;}}
struct Search{
 long long nodes=0;vector<pair<int,int>>path;vector<vector<pair<int,int>>>solutions;
 void dfs(R r,U p,U n,int k){nodes++;if(!(r.a|r.b)){solutions.push_back(path);return;}if(k==0||!possible[k][pc(r.a)][pc(r.b)])return;
  for(U m=p;m;){int y=first(m);U bit=U(1)<<y;m^=bit;R rr=sub(r,omask[y],1);if(!possible[k-1][pc(rr.a)][pc(rr.b)])p^=bit;}
  for(U m=n;m;){int y=first(m);U bit=U(1)<<y;m^=bit;R rr=sub(r,omask[y],-1);if(!possible[k-1][pc(rr.a)][pc(rr.b)])n^=bit;}
  int best=-1,bscore=100,extra=0;U avail=p|n;
  for(U m=r.a|r.b;m;){int x=first(m);U b=U(1)<<x;m^=b;U c=cmask[x]&avail;int m1=pc(c);if(!m1)return;bool pos=r.a&b;int mincon=(cmask[x]&(pos?p:n))?1:2;if(m1<mincon)return;extra+=mincon-1;int score=pc(c&p)+pc(c&n);if(score<bscore){best=x;bscore=score;}}
  if(pc(r.a|r.b)+extra>8*k)return;
  for(U m=cmask[best]&avail;m;){int y=first(m);U b=U(1)<<y;m^=b;for(int s:{1,-1})if((s==1?p:n)&b){path.push_back({y,s});dfs(sub(r,omask[y],s),p&~b,n&~b,k-1);path.pop_back();}p&=~b;n&=~b;}
 }
};
int main(int argc,char**argv){
 int S=argc>1?stoi(argv[1]):17;assert(S>=16&&S<=19);string cache=argc>2?argv[2]:"";if(!cache.empty())filesystem::create_directories(cache);
 init();vector<uint64_t>prev{0};const uint64_t expected[9]={0,1,4,10,65,357,3276,33192,381403};cout<<"budget="<<S<<" threads="<<omp_get_max_threads()<<"\n"<<flush;
 for(int e=1;e<=S/2;e++){
  auto start=chrono::steady_clock::now();
  if(e>1){string fn=cache+"/even-"+to_string(e)+".bin";bool loaded=false;
   if(!cache.empty()&&filesystem::exists(fn)){ifstream in(fn,ios::binary);uint64_t n;in.read((char*)&n,8);vector<uint64_t>curr(n);in.read((char*)curr.data(),n*8);assert(in&&in.peek()==EOF);prev.swap(curr);loaded=true;}
   if(!loaded){int nt=omp_get_max_threads();vector<unordered_set<uint64_t>>sets(nt);
    #pragma omp parallel
    {int t=omp_get_thread_num();auto &curr=sets[t];curr.reserve(prev.size()*15/nt+100);
     #pragma omp for schedule(dynamic,64)
     for(size_t i=0;i<prev.size();i++){auto P=decode(prev[i],e-1);for(int v:even)if(find(P.begin(),P.end(),v)==P.end()){P.push_back(v);uint64_t z;if(canon(P,z,true))curr.insert(z);P.pop_back();}}
    }
    vector<uint64_t>all;size_t n=0;for(auto&s:sets)n+=s.size();all.reserve(n);for(auto&s:sets){all.insert(all.end(),s.begin(),s.end());unordered_set<uint64_t>().swap(s);}sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end()),all.end());prev.swap(all);
    if(!cache.empty()){ofstream out(fn+".tmp",ios::binary);uint64_t n=prev.size();out.write((char*)&n,8);out.write((char*)prev.data(),n*8);assert(out);out.close();filesystem::rename(fn+".tmp",fn);}
   }
  }
  if(e<=8)assert(prev.size()==expected[e]);cout<<"e="<<e<<" generated="<<prev.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;
  uint64_t mass=0;long long passed=0,nodes=0;array<uint64_t,20>counts{};
  #pragma omp parallel reduction(+:mass,passed,nodes)
  {Search search;array<uint64_t,20>local{};
   #pragma omp for schedule(dynamic,32)
   for(size_t i=0;i<prev.size();i++){
    auto P=decode(prev[i],e);assert(P[0]==0);for(int j=0;j<e;j++){assert(dist[P[j]][0]%2==0);for(int k=0;k<j;k++)assert(P[j]!=P[k]);}
    uint64_t z;assert(canon(P,z)&&z==prev[i]);mass+=128*40320/stabilizer(P);
    R r{~U(0),0};for(int v:P)r=sub(r,emask[v],-1);int signs=0;
    for(int j=0;j<(1<<e);j++){
     if(j){int next=j^(j>>1),d=next^signs,k=countr_zero((unsigned)d);r=sub(r,emask[P[k]],(next&d)?-1:1);signs=next;}
     if(!possible[S-e][pc(r.a)][pc(r.b)])continue;
     passed++;search.path.clear();search.solutions.clear();search.dfs(r,~U(0),~U(0),S-e);
     for(auto&sol:search.solutions){int s=e+sol.size();assert(s>=16&&s<=S);vector<pair<int,int>>q;for(int k=0;k<e;k++)q.push_back({P[k],(signs>>k&1)?1:-1});for(auto[y,sgn]:sol)q.push_back({odd[y],sgn});sort(q.begin(),q.end());for(int k=1;k<s;k++)assert(q[k-1].first!=q[k].first);for(int x=0;x<256;x++){int sum=0;for(auto[y,sgn]:q)if(dist[x][y]<=2)sum+=sgn;assert((sum-1)%3==0);}local[s]++;
      #pragma omp critical
      {cout<<"solution e="<<e<<" s="<<s<<":";for(auto[y,sgn]:q)cout<<" "<<y<<":"<<sgn;cout<<"\n";}
     }
    }
   }
   nodes+=search.nodes;
   #pragma omp critical
   for(int s=0;s<=S;s++)counts[s]+=local[s];
  }
  assert(mass==choose(128,e));cout<<"e="<<e<<" mass="<<mass<<" passed="<<passed<<" nodes="<<nodes<<" counts=";for(int s=16;s<=S;s++)cout<<counts[s]<<",";cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;
 }
 cout<<"PASS all nonempty smaller even supports for budget "<<S<<"\n";
}
