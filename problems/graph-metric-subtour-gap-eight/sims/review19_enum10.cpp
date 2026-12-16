#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
template<int N> struct Canon {
 int a[N], c[N], next[N], p[N], start[N+1], K;
 U best;
 void rec(int i){
  if(i==N){U m=0;for(int j=1;j<N;++j)for(int k=0;k<j;++k)if(a[p[k]]>>p[j]&1)m|=U(1)<<(j*(j-1)/2+k);best=min(best,m);return;}
  int end=start[c[p[i]]+1];
  int done=0;
  for(int j=i;j<end;++j){int v=p[j];bool twin=false;for(int d=done;d;d&=d-1){int w=__builtin_ctz(d);if(((a[v]^a[w])&~((1<<v)|(1<<w)))==0){twin=true;break;}}if(twin)continue;done|=1<<v;swap(p[i],p[j]);rec(i+1);swap(p[i],p[j]);}
 }
 U operator()(U m){
  fill(a,a+N,0);fill(c,c+N,0);
  for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
  int oldK=1;
  for(;;){pair<U,int> sig[N];for(int i=0;i<N;++i){U s=U(c[i])<<40;for(int x=a[i];x;x&=x-1)s+=U(1)<<(4*c[__builtin_ctz(x)]);sig[i]={s,i};}sort(sig,sig+N);K=0;for(int i=0;i<N;++i){if(!i||sig[i].first!=sig[i-1].first)++K;next[sig[i].second]=K-1;p[i]=sig[i].second;}copy(next,next+N,c);if(K==oldK||K==N)break;oldK=K;}
  start[0]=0;for(int i=1;i<N;++i)if(c[p[i]]!=c[p[i-1]])start[c[p[i]]]=i;start[K]=N;
  best=~U(0);rec(0);return best;
 }
};
template<int N> void run(){U x;unordered_set<U> out;Canon<N> can;int count=0;while(cin>>x){++count;for(U s=1;s<(1<<(N-1));++s)out.insert(can(x|(s<<((N-1)*(N-2)/2))));}vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());cerr<<N<<": "<<count<<" bases, "<<v.size()<<" classes\n";for(U m:v)cout<<m<<'\n';}
int main(int argc,char**argv){int n=atoi(argv[1]);if(n==8)run<8>();else if(n==9)run<9>();else return 1;return 0;}
