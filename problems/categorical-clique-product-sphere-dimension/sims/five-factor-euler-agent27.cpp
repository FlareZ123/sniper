// Exact signed-cover count for K2 x K3^(q+1), q=1,2,3.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using I=int64_t;using L=__int128_t;
string fmt(L n){if(n==0)return"0";bool neg=n<0;if(neg)n=-n;string r;while(n){r.push_back('0'+n%10);n/=10;}if(neg)r.push_back('-');reverse(r.begin(),r.end());return r;}
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):3;assert(q>=1&&q<=3);int n=1;for(int i=0;i<q;++i)n*=3;const U full=(1u<<n)-1;
 vector<vector<int>> v(n,vector<int>(q));for(int a=0;a<n;++a){int x=a;for(int j=0;j<q;++j){v[a][j]=x%3;x/=3;}}
 vector<U> boxes(n);for(int x=0;x<n;++x)for(int y=0;y<n;++y){bool yes=1;for(int j=0;j<q;++j)yes&=v[x][j]!=v[y][j];if(yes)boxes[x]|=1u<<y;}
 unordered_map<U,I> w;w[0]=1;
 for(int i=0;i<n;++i){auto next=w;for(auto [u,z]:w)next[u|boxes[i]]-=z;for(auto it=next.begin();it!=next.end();)if(!it->second)it=next.erase(it);else ++it;w.swap(next);}
 cerr<<"q="<<q<<" mask count="<<w.size()<<" signed cover="<<w[full]<<"\n";
 vector<pair<U,I>> c;vector<int32_t> F(size_t(1)<<n);for(auto [u,z]:w){c.push_back({full^u,z});F[full^u]=z;}
 for(U bit=1;bit<=full;bit<<=1)for(size_t start=0;start<F.size();start+=2*bit){auto *a=F.data()+start,*b=a+bit;for(U j=0;j<bit;++j)b[j]+=a[j];}
 L ans=0;uint64_t pairs=0;for(auto [a,x]:c)for(auto [b,y]:c)if(!(a&b)){++pairs;ans+=L(x)*y*F[full^(a|b)];}
 cout<<"q+1="<<q+1<<" ordered disjoint pairs="<<pairs<<" signed cover="<<fmt(ans)<<" reduced Euler="<<fmt(-ans)<<"\n";
}
