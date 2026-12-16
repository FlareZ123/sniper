#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;
struct State { vector<int> counts, single; };
struct Assignment { vector<int> x, c; int left; };
Key key(const vector<int>&c,const vector<int>&s) {
  Key v=0; for(int a:c)v=(v<<4)|a;v=(v<<4)|s.size();for(int a:s)v=(v<<4)|(a+1);return v;
}
struct DSU {vector<int> p; DSU(int n):p(n){iota(p.begin(),p.end(),0);} int root(int i){return p[i]==i?i:p[i]=root(p[i]);}void join(int a,int b){a=root(a);b=root(b);if(a!=b)p[a]=b;}};
void audit(int k){
 int n=2*k-1,m=n-2;
 unordered_map<Key,int> ids;vector<State> states;
 auto get=[&](const vector<int>&c,const vector<int>&s){Key z=key(c,s);auto it=ids.find(z);if(it!=ids.end())return it->second;int i=states.size();ids[z]=i;states.push_back({c,s});return i;};
 vector<Assignment> as;vector<int>x(m),c(k);uint64_t limit=1;for(int i=0;i<m;i++)limit*=k;
 for(uint64_t j=0;j<limit;j++){uint64_t z=j;fill(c.begin(),c.end(),0);for(int i=0;i<m;i++){x[i]=z%k;z/=k;c[x[i]]++;}if(*min_element(c.begin(),c.end())==0)continue;auto cc=c;cc[x[0]]+=2;vector<int>s;for(int i=1;i<m;i++)if(cc[x[i]]==1)s.push_back(x[i]);as.push_back({x,c,get(cc,s)});}
 vector<int> content(k,1);
 auto gen=[&](auto&&self,int i,int rem)->void{if(i==k-1){if(rem<1)return;content[i]=rem;vector<int>s;for(int j=0;j<k;j++)if(content[j]==1)s.push_back(j);do{get(content,s);}while(next_permutation(s.begin(),s.end()));return;}for(int a=1;a<=rem-(k-i-1);a++){content[i]=a;self(self,i+1,rem-a);}};gen(gen,0,n);
 assert(ids.size()==states.size());
 long tests=0,connected=0,first=0,last=0,exceptional=0;
 for(int u=0;u<m;u++)for(int v=u+1;v<m;v++){
  vector<int> ord;for(int i=0;i<m;i++)if(i!=u&&i!=v)ord.push_back(i);
  vector<vector<int>> rc;rc.reserve(as.size());for(auto&a:as){auto cc=a.c;cc[a.x[u]]++;cc[a.x[v]]++;rc.push_back(move(cc));}
  do{DSU d(states.size());for(size_t j=0;j<as.size();j++){auto&a=as[j];auto&cc=rc[j];vector<int>s;for(int i:ord)if(cc[a.x[i]]==1)s.push_back(a.x[i]);auto it=ids.find(key(cc,s));assert(it!=ids.end());d.join(a.left,it->second);}
   map<int,int> sizes;for(int i=0;i<(int)states.size();i++)sizes[d.root(i)]++;
   if(sizes.size()==1){connected++;}
   else {
    assert(sizes.size()==(size_t)k);
    bool isfirst=true,islast=true,isspecial=true;vector<int> rfirst(k,-1),rlast(k,-1),rspecial(k,-1);
    auto chk=[](vector<int>&r,int a,int root){if(r[a]==-1)r[a]=root;return r[a]==root;};
    for(int i=0;i<(int)states.size();i++){auto&s=states[i];int root=d.root(i);assert(!s.single.empty());isfirst&=chk(rfirst,s.single.front(),root);islast&=chk(rlast,s.single.back(),root);if(k==3){int a=s.single.size()==1?s.single[0]:int(find(s.counts.begin(),s.counts.end(),3)-s.counts.begin());assert(a<k);isspecial&=chk(rspecial,a,root);}}
    if(isfirst){assert(u==0);first++;}else if(islast){assert(u==0);last++;}else{assert(k==3&&u!=0&&isspecial);exceptional++;}
   }tests++;
  }while(next_permutation(ord.begin(),ord.end()));
 }
 cout<<"k="<<k<<" n="<<n<<" full-support states="<<states.size()<<" surjections="<<as.size()<<" tests="<<tests<<" connected="<<connected<<" first="<<first<<" last="<<last<<" exceptional="<<exceptional<<"\n";
}
int main(){for(int k:{3,4,5})audit(k);}
