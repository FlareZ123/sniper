// Bounded heuristic only. The score and every emitted witness are exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int N=81;
const array<int,5> labels={0,3,7,15,67};
int sub(int x,int y){return (x%3-y%3+3)%3+3*((x/3-y/3+27)%27);}
int add(int x,int y){return (x%3+y%3)%3+3*((x/3+y/3)%27);}
int adjacent[N][5],edgecolor[N][N];
struct Config {
 array<bool,N> in{};
 array<int,N> degree{},partner{},private_count{};
 array<int,5>color_count{};
 int size=0,empty=N,private_points=0,singletons=0;
 void flip(int a){
  int change=in[a]?-1:1;
  for(int v:adjacent[a]){
   if(degree[v]==1){--singletons;int p=partner[v];--color_count[edgecolor[p][v]];if(--private_count[p]==0)--private_points;}
   if(degree[v]==0)--empty;
   degree[v]+=change;partner[v]^=a;
   if(degree[v]==0)++empty;
   if(degree[v]==1){++singletons;int p=partner[v];++color_count[edgecolor[p][v]];if(private_count[p]++==0)++private_points;}
  }
  in[a]=!in[a];size+=change;
 }
 int score()const{return size+empty+private_points;}
 int shortage()const{int r=0;for(int x:color_count)r+=max(0,2-x);return r;}
 vector<int> left()const{vector<int>a;for(int x=0;x<N;++x)if(in[x])a.push_back(x);return a;}
 vector<int> right()const{
  vector<int>v;array<bool,N>used{};
  for(int x=0;x<N;++x)if(!degree[x])v.push_back(x);
  for(int x=0;x<N;++x)if(degree[x]==1&&!used[partner[x]]){v.push_back(x);used[partner[x]]=true;}
  return v;
 }
 void verify()const{
  auto a=left(),v=right();assert(int(a.size()+v.size())==score());
  for(int x:a){int d=0;for(int y:v)for(int s:labels)d+=sub(x,y)==s;assert(d<=1);}
  for(int y:v){int d=0;for(int x:a)for(int s:labels)d+=sub(x,y)==s;assert(d<=1);}
 }
};
void save(const char*path,const Config&c,long long steps,double seconds){
 c.verify();ofstream out(path);auto a=c.left(),v=c.right();
 out<<"{\"status\":\""<<(c.score()>=82?"WITNESS":"HEURISTIC_BEST_ONLY")<<"\",\"group\":[3,27],\"targets\":[0,3,7,15,67],\"score\":"<<c.score()<<",\"steps\":"<<steps<<",\"seconds\":"<<seconds<<",\"left\":[";
 for(size_t i=0;i<a.size();++i)out<<(i?",":"")<<a[i];out<<"],\"right\":[";
 for(size_t i=0;i<v.size();++i)out<<(i?",":"")<<v[i];out<<"],\"representations\":[";
 for(int j=0;j<5;++j){int r=0;for(int x:a)for(int y:v)r+=sub(x,y)==labels[j];out<<(j?",":"")<<r;}
 out<<"]}\n";
}
int main(int argc,char**argv){
 double seconds=argc>1?atof(argv[1]):120;uint64_t seed=argc>2?strtoull(argv[2],nullptr,10):3505286;
 const char*path=argc>3?argv[3]:"sstar_private_best35.json";
 for(int a=0;a<N;++a)for(int j=0;j<5;++j){adjacent[a][j]=sub(a,labels[j]);edgecolor[a][adjacent[a][j]]=j;}
 mt19937_64 rng(seed);uniform_real_distribution<double>uniform(0,1);
 array<Config,N>best;array<int,N>bestscore;bestscore.fill(-1);
 Config overall;int global=overall.score();long long steps=0,runs=0;
 // The empty-set score81 is trivial, so records below maximize over sizes30..41.
 global=-1;auto begin=chrono::steady_clock::now();
 vector<int>sizes={41,40,39,38,37,36,35,34,33,32,31,30};
 for(;;){
  double elapsed=chrono::duration<double>(chrono::steady_clock::now()-begin).count();if(elapsed>=seconds)break;
  int k=sizes[runs%sizes.size()];Config c;vector<int>inside,outside;
  if(bestscore[k]>=0&&(rng()%4)){c=best[k];}
  else{
   vector<int>p(N);for(int i=0;i<N;++i)p[i]=i;shuffle(p.begin(),p.end(),rng);
   for(int i=0;i<k;++i)c.flip(p[i]);
  }
  for(int x=0;x<N;++x)(c.in[x]?inside:outside).push_back(x);
  double secondary=0;double penalty=(rng()%3==0?0.8:rng()%2==0?1.5:2.4);
  const int length=40000;
  for(int t=0;t<length;++t){
   ++steps;int i=rng()%inside.size(),j=rng()%outside.size(),a=inside[i],b=outside[j];
   double old=c.score()+secondary*c.singletons-penalty*c.shortage();
   c.flip(a);c.flip(b);double delta=c.score()+secondary*c.singletons-penalty*c.shortage()-old;
   double temperature=1.1*pow(0.025/1.1,double(t)/length);
   if(delta>=0||uniform(rng)<exp(delta/temperature)){inside[i]=b;outside[j]=a;}
   else{c.flip(b);c.flip(a);}
   if(!c.shortage()&&c.score()>bestscore[k]){best[k]=c;bestscore[k]=c.score();}
   if(!c.shortage()&&c.score()>global){
    global=c.score();overall=c;elapsed=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
    save(path,c,steps,elapsed);cout<<"best="<<global<<" a="<<k<<" v="<<c.right().size()<<" steps="<<steps<<" seconds="<<elapsed<<endl;
    if(global>=82)return 1;
   }
   if((steps&4095)==0&&chrono::duration<double>(chrono::steady_clock::now()-begin).count()>=seconds)break;
  }
  ++runs;
 }
 double elapsed=chrono::duration<double>(chrono::steady_clock::now()-begin).count();save(path,overall,steps,elapsed);
 cout<<"NO_WITNESS_FOUND best="<<global<<" steps="<<steps<<" seconds="<<elapsed<<" sizes";
 for(int k:sizes)cout<<" "<<k<<":"<<bestscore[k];cout<<endl;
 return 0;
}
