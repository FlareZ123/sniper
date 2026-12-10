// Standalone exact growth-tree census of the balanced seam types.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using V=std::vector<int>;
using U=std::uint64_t;
int M;
std::vector<U> B,E,I,L,H;
V rev(V a){std::reverse(a.begin(),a.end());return a;}
V norm(V a){if(a.front()<a.back())std::reverse(a.begin(),a.end());return a;}
int split_at(const V& p,int m){int s=0;for(int i=0;i<(int)p.size();i++){s+=p[i];if(s==m)return i+1;if(s>m)break;}return -1;}
V parent(const V& p){
 int a=p.front(),b=p.back();assert(a>b);V q;
 if(a<2*b){q=p;q.front()=b;q.back()=2*b-a;}
 else if(a==2*b){q=p;q.front()=b;q.pop_back();}
 else{q={a-2*b,b};q.insert(q.end(),p.begin()+1,p.end()-1);}
 return norm(q);
}
bool cyclic(const V& p){int n=std::accumulate(p.begin(),p.end(),0),x=0,k=0;V f;f.reserve(n);for(int a:p){n-=a;for(int j=0;j<a;j++)f.push_back(n+j);}do{x=f[x];k++;}while(x!=0);return k==(int)f.size();}
void count_pair(const V& p,int m,int k){
 B[m]++;if(p.back()==1)E[m]++;
 // A seam is a shared boundary on one side and a length-2 midpoint on the other.
 std::uint64_t ac=0,bc=0,am=0,bm=0;int t=0;
 for(int j=0;j<k;j++){t+=p[j];ac|=U(1)<<t;if(p[j]==2)am|=U(1)<<(t-1);}
 t=0;for(int j=(int)p.size()-1;j>=k;j--){t+=p[j];bc|=U(1)<<t;if(p[j]==2)bm|=U(1)<<(t-1);}
 if((ac&bm)||(bc&am))return;
 I[m]++;if(p.back()!=1)return;L[m]++;
 if(m==1 || p[k-1]==1 || p[k]==1){H[m]++;assert(cyclic(p));}
}
void dfs(const V& p,int m){
 assert(std::accumulate(p.begin(),p.end(),0)==2*m);int k=split_at(p,m);assert(k>0);
 count_pair(p,m,k);if(m>1){V r=rev(p);count_pair(r,m,(int)p.size()-k);}
 if(m==M)return;
 int a=p.front(),b=p.back();std::set<V> children;
 auto add=[&](V q,int c){assert(c>0);if(m+c<=M && split_at(q,m+c)>0)children.insert(std::move(q));};
 if(a>b){V q=p;q.front()=2*a-b;q.back()=a;add(q,a-b);}
 for(V q:{p,rev(p)}){
  int x=q[0];if(q.size()>=2){int u=q[1];V w={x+2*u};w.insert(w.end(),q.begin()+2,q.end());w.push_back(u);add(w,u);}
  V w=q;w[0]=2*x;w.push_back(x);add(w,x);
 }
 for(auto& q:children){assert(parent(q)==p);int size=std::accumulate(q.begin(),q.end(),0);dfs(q,size/2);}
}
int main(int argc,char**argv){M=argc>1?std::stoi(argv[1]):23;assert(M>=1&&M<=30);B.resize(M+1);E=B;I=B;L=B;H=B;dfs({1,1},1);
 for(int m=1;m<=M;m++){U x=L[m],y=I[m];for(int j=1;j<m;j++){x+=H[j]*E[m-j];y+=2*L[j]*E[m-j];}assert(x==E[m]&&y==B[m]);std::cout<<m<<" "<<B[m]<<" "<<E[m]<<" "<<I[m]<<" "<<L[m]<<" "<<H[m]<<"\n";}
}
