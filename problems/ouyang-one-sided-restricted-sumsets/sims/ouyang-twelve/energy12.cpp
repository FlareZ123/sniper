#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;const int N=12;
int p,bs[N],mn[N];
int b2(int x){return x*(x-1)/2;}
int minb2(int sum,int cnt){assert(cnt>0&&sum>=0);int a=sum/cnt,b=sum%cnt;return (cnt-b)*b2(a)+b*b2(a+1);}
// Pollard implies upper partial sums of the signed nonzero correlation
// multiplicities by those for an interval of the same size.  Enforce the
// mandatory lower correlations on every signed difference in B-B.
int Eupper(int t,const vector<int>&weights){int s=min(t,p-t),base=t-s, r=weights.size(),L=max(base,t-10),all=b2(t),ans=0,pref=0,prev=0;assert(2*r<p);
 for(int i=1;i<=r;i++){pref+=base+max(0,s-i);int z=min(pref,all-(r-i)*L-(p/2-r)*base);if(z<prev)return -1;ans+=weights[i-1]*(z-prev);prev=z;}return ans;}
bool check(int m,int D){vector<int>cnt(p/2+1);for(int i=0;i<N;i++)for(int j=0;j<i;j++){int d=abs(bs[i]-bs[j]);cnt[min(d,p-d)]++;}vector<int> w;for(int z:cnt)if(z)w.push_back(z);assert(2*(int)w.size()+1==D);sort(w.rbegin(),w.rend());int X=m+8,c=p-X;
 int lowA=minb2(N*(m-1),X)+minb2(N,c),lowX=minb2(N*(m-1),m)+minb2(N*X-N*(m-1),p-m);
 return Eupper(m,w)>=lowA&&Eupper(X,w)>=lowX;
}
int main(int argc,char**argv){ofstream out(argv[1]);for(int i=2;i<argc;i++){ifstream in(argv[i]);int D,m,d;map<pair<int,int>,long long> a,b;while(in>>p>>D>>m>>d){for(int& x:bs)in>>x;for(int& x:mn)in>>x;a[{p,D}]++;if(!check(m,D))continue;b[{p,D}]++;out<<p<<' '<<D<<' '<<m<<' '<<d;for(int x:bs)out<<' '<<x;for(int x:mn)out<<' '<<x;out<<'\n';}for(auto [k,v]:a)cerr<<k.first<<' '<<k.second<<' '<<v<<' '<<b[k]<<'\n';}}
