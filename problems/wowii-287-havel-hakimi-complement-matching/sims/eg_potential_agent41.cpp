#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using V=vector<int>;
struct Stats{uint64_t total=0,safe=0,regular=0,exceptional=0,graphical=0,low=0,high=0;};
int potential(const V&a){int N=a.size(),sum=0,B=INT32_MAX;for(int t=1;t<=N;++t){sum+=a[t-1];int f=t*t-sum;for(int i=t;i<N;i++)f+=min(t,a[i]);B=min(B,f);}return B;}
bool safe(const V&a){return count_if(a.begin(),a.end(),[](int x){return x>0;})>=a.front()+2;}
V step(const V&a){assert(safe(a));V b(a.begin()+1,a.end());for(int j=0;j<a.front()+1;j++)--b[j];sort(b.rbegin(),b.rend());return b;}
bool graphical(const V&a){int n=a.size(),s=0,tot=0;for(int v:a)tot+=v+1;if(tot%2)return false;for(int t=1;t<=n;t++){s+=a[t-1]+1;int rhs=t*(t-1);for(int i=t;i<n;i++)rhs+=min(t,a[i]+1);if(s>rhs)return false;}return true;}
void test(const V&a,Stats& st){++st.total;int B=potential(a);if(safe(a)){++st.safe;V b=step(a);int diff=B-potential(b);bool ex=a[1]<=1;assert(diff<=(ex?3:2));if(ex)++st.exceptional;else ++st.regular;}
 if(!graphical(a))return;
 ++st.graphical;
 V b=a;int r=0,k=1,q=-1;while(safe(b)){if(b.front()>=2)++r;else if(q<0)q=count(b.begin(),b.end(),1);b=step(b);++k;}if(b.front()>=2){++st.high;assert(B<=1+2*(k-1));}else{++st.low;if(q<0)q=count(b.begin(),b.end(),1);assert(k==r+q/3+1);if(r>=2){assert(B<=(q? q+2*r:2*r+2));assert(B<=3*(k-1));}}
}
void gen(V&a,int i,int maxv,Stats& st){if(i==(int)a.size()){test(a,st);return;}for(int x=0;x<=maxv;x++){a[i]=x;gen(a,i+1,x,st);}}
int main(){Stats all;for(int n=3;n<=12;n++){Stats st;V a(n);gen(a,0,n-2,st);cout<<"n="<<n<<" lists="<<st.total<<" safe="<<st.safe<<" regular="<<st.regular<<" exceptional="<<st.exceptional<<" graphical="<<st.graphical<<" high-final="<<st.high<<" low-final="<<st.low<<" PASS\n";all.total+=st.total;all.safe+=st.safe;all.regular+=st.regular;all.exceptional+=st.exceptional;all.graphical+=st.graphical;all.high+=st.high;all.low+=st.low;}cout<<"TOTAL lists="<<all.total<<" safe="<<all.safe<<" regular="<<all.regular<<" exceptional="<<all.exceptional<<" graphical="<<all.graphical<<" high-final="<<all.high<<" low-final="<<all.low<<" PASS\n";}
