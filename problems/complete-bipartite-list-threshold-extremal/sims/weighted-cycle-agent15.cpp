#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int bit(int n,int i,int j){if(i>j)swap(i,j);return i*(2*n-i-1)/2+j-i-1;}
U power(U a,int b){U r=1;while(b--)r*=a;return r;}
int main(){U graphs=0,cutchecks=0,girthchecks=0;for(int n=3;n<=6;++n){int M=n*(n-1)/2;vector<vector<U>> cycles(n+1);for(int S=1;S<(1<<n);++S){vector<int> v;for(int i=0;i<n;++i)if(S>>i&1)v.push_back(i);int l=v.size();if(l<3)continue;do{if(v[1]>v.back())continue;U mask=0;for(int i=0;i<l;++i)mask|=U(1)<<bit(n,v[i],v[(i+1)%l]);cycles[l].push_back(mask);}while(next_permutation(v.begin()+1,v.end()));}
vector<U> cuts;for(int S=1;S<(1<<(n-1));++S){U c=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if((S>>i&1)!=(S>>j&1))c|=U(1)<<bit(n,i,j);cuts.push_back(c);}
for(U G=0;G<(U(1)<<M);++G){++graphs;int m=__builtin_popcountll(G);if(!m)continue;int g=n+1;vector<vector<int>> count(n+1,vector<int>(M));for(int l=3;l<=n;++l)for(U C:cycles[l])if((C&G)==C){g=min(g,l);for(int e=0;e<M;++e)if(C>>e&1)++count[l][e];}for(U cut:cuts){cut&=G;U d=__builtin_popcountll(cut);if(!d)continue;for(int l=3;l<=n;++l){U w=0;for(int e=0;e<M;++e)if(cut>>e&1)w+=count[l][e];assert(w*w<=U(l-1)*(l-1)*d*d*power(2*m,l-2));++cutchecks;}}
if(g<=n){int h=(g-1)/2;for(int l=g;l<=n;++l){int s=l-1-2*h;for(int e=0;e<M;++e)if(G>>e&1){U c=count[l][e];if(s<=1)assert(c<=2*U(m));else assert(c*c<=4*U(m)*m*power(2*m,s));++girthchecks;}}}}}cout<<"graphs="<<graphs<<" cut_checks="<<cutchecks<<" girth_codegree_checks="<<girthchecks<<"\n";}
