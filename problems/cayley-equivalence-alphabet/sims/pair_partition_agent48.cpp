#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using N=uint64_t;using T=array<int,4>;
int n; array<int,12>w{};N countp[13]{},countq[13]{},total[13]{};N partitions=0;
bool distinct(T const&t){auto x=t;sort(x.begin(),x.end());return adjacent_find(x.begin(),x.end())==x.end();}
bool avoids(vector<T>const&v,array<int,12>const&rank){for(auto t:v)if(rank[t[0]]<rank[t[1]]&&rank[t[1]]<rank[t[2]]&&rank[t[2]]<rank[t[3]])return false;return true;}
void process(int k){partitions++;set<T>ps,qs;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++){
 if(w[c]==w[d]){T t={w[a],w[e],w[b],w[c]};if(distinct(t))ps.insert(t);}
 if(w[d]==w[e]){T t={w[a],w[c],w[d],w[b]};if(distinct(t))qs.insert(t);}}
 vector<T>p(ps.begin(),ps.end()),q(qs.begin(),qs.end());array<int,12>rank{};for(int i=0;i<k;i++)rank[i]=i;
 do{total[k]++;countp[k]+=avoids(p,rank);countq[k]+=avoids(q,rank);}while(next_permutation(rank.begin(),rank.begin()+k));}
void gen(int i,int k){if(i==n){process(k);return;}for(int x=0;x<=k;x++){w[i]=x;gen(i+1,k+(x==k));}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):10;if(n<1||n>12)return 1;gen(0,0);N p=0,q=0,t=0;cout<<"partitions "<<partitions<<"\n";for(int k=1;k<=n;k++){cout<<k<<" "<<total[k]<<" "<<countp[k]<<" "<<countq[k]<<"\n";p+=countp[k];q+=countq[k];t+=total[k];}cout<<"total "<<t<<" "<<p<<" "<<q<<"\n";}
