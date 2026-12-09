#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
#ifndef ORDER
#define ORDER 8
#endif
constexpr int N=ORDER;
using Adj=array<unsigned,N>;
using Perm=array<int,N>;
Adj a;
array<int,N> col;
vector<Perm> aut;
Perm p;
void rec(unsigned used,int k) {
 if(k==N){aut.push_back(p);return;}
 int i=k;for(int j=0;j<N;j++) if(!(used>>j&1)&&col[i]==col[j]){
  bool good=true;for(int t=0;t<k;t++)if(((a[i]>>t)&1)!=((a[j]>>p[t])&1)){good=false;break;}
  if(good){p[i]=j;rec(used|(1<<j),k+1);}
 }
}
void refine(){
 for(int i=0;i<N;i++)col[i]=popcount(a[i]);
 for(int t=0;t<N;t++){
  array<array<int,N+1>,N> sig{};
  for(int i=0;i<N;i++){sig[i][0]=col[i];for(int j=0;j<N;j++)if(a[i]>>j&1)sig[i][1+col[j]]++;}
  array<int,N> idx;for(int i=0;i<N;i++)idx[i]=i;
  sort(idx.begin(),idx.end(),[&](int i,int j){return sig[i]<sig[j];});
  array<int,N> nc{};int c=0;for(int t=0;t<N;t++){if(t&&sig[idx[t]]!=sig[idx[t-1]])c++;nc[idx[t]]=c;}
  if(nc==col)break;col=nc;if(c==N-1)break;
 }
}
int image(int s,const Perm&p){int t=0;for(int i=0;i<N;i++)if(s>>i&1)t|=1<<p[i];return t;}
bool check(){
 bool all=true;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(col[i]==col[j])all=false;if(all)return false;
 aut.clear();rec(0,0);if(aut.size()==1)return false;
 bool base2=false;for(int i=0;i<N;i++){
  bool b=true;for(size_t k=1;k<aut.size();k++)if(aut[k][i]==i){b=false;break;}if(b)return false;
  for(int j=i+1;j<N;j++){bool b=true;for(size_t k=1;k<aut.size();k++)if(aut[k][i]==i&&aut[k][j]==j){b=false;break;}base2|=b;}
 }if(!base2)return false;
 int regular4=-1;
 for(int s=1;s<(1<<N);s++){
  int t=popcount((unsigned)s);if(t>4)continue;bool reg=true;for(size_t k=1;k<aut.size();k++)if(image(s,aut[k])==s){reg=false;break;}
  if(reg){if(t<4)return false;regular4=s;}
 }
 if(regular4<0)return false;
 cout<<"FOUND "<<aut.size()<<" witness "<<regular4<<"\n";for(int i=0;i<N;i++)cout<<a[i]<<" ";cout<<"\n";for(auto g:aut){for(int i=0;i<N;i++)cout<<g[i]<<" ";cout<<"\n";}return true;
}
array<int,N> ordered;
uint64_t best;
void canonrec(int k,unsigned used,uint64_t value){
 if(k==N){best=min(best,value);return;}
 if(value>best)return;
 unsigned seen=0;for(int j=0;j<N;j++)if(!(used>>j&1)&&col[j]==ordered[k]){
  bool twin=false;for(int t=0;t<j;t++)if(seen>>t&1)if(((a[j]^a[t])&~((1u<<j)|(1u<<t)))==0){twin=true;break;}if(twin)continue;
  seen|=1<<j;p[k]=j;uint64_t v=value;for(int i=0;i<k;i++)if(a[j]>>p[i]&1)v|=1ULL<<(k*(k-1)/2+i);canonrec(k+1,used|(1<<j),v);
 }
}
uint64_t canonical(){ordered=col;sort(ordered.begin(),ordered.end());best=~0ULL;canonrec(0,0,0);return best;}
Adj decode(uint64_t c){Adj b{};for(int j=0;j<N;j++)for(int i=0;i<j;i++)if(c>>(j*(j-1)/2+i)&1){b[i]|=1<<j;b[j]|=1<<i;}return b;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream f(argv[1]);bool gen=argc>2;unordered_set<uint64_t> seen;Adj b{};long long k=0,checked=0;while(f>>b[0]){for(int i=1;i<N-1;i++)f>>b[i];k++;for(unsigned s=0;s<(1<<(N-1));s++){a=b;a[N-1]=s;for(int i=0;i<N-1;i++)if(s>>i&1)a[i]|=1<<(N-1);refine();if(gen){auto [it,fresh]=seen.insert(canonical());if(!fresh)continue;}checked++;if(check()){cout<<"checked "<<checked<<" from "<<k<<"\n";return 0;}}if(k%10000==0)cerr<<"parents "<<k<<" checked "<<checked<<"\n";}cout<<"none "<<checked<<" distinct="<<seen.size()<<" parents="<<k<<"\n";if(gen){ofstream out(argv[2]);for(auto c:seen){Adj d=decode(c);for(int i=0;i<N;i++)out<<d[i]<<" ";out<<"\n";}}}
