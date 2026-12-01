#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int K=7,N=1<<K,E=K*(K-1)/2;
int main(){array<array<int,K>,K> ix{};int p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++)ix[i][j]=ix[j][i]=p++;vector<array<int,E>> perms;array<int,K> perm{};for(int i=0;i<K;i++)perm[i]=i;do{array<int,E> a{};p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++)a[p++]=ix[perm[i]][perm[j]];perms.push_back(a);}while(next_permutation(perm.begin(),perm.end()));vector<bool> seen(1<<E);int total=0;for(int m=0;m<(1<<E);m++){if(seen[m])continue;total++;for(auto &a:perms){int x=0;for(int t=m;t;t&=t-1)x|=1<<a[__builtin_ctz((unsigned)t)];seen[x]=true;}array<int,K> adj{};p=0;for(int j=1;j<K;j++)for(int i=0;i<j;i++,p++)if(m>>p&1){adj[i]|=1<<j;adj[j]|=1<<i;}array<bool,N> good{};good[0]=true;array<int,K+1> w{};for(int s=1;s<N;s++){int a=s&(s-1);if((good[s]=good[a]&&((adj[__builtin_ctz((unsigned)s)]&a)==a)))w[__builtin_popcount((unsigned)s)]++;}cout<<m;for(int j=1;j<=K;j++)cout<<" "<<w[j];cout<<"\n";}cerr<<total<<" types\n";}
