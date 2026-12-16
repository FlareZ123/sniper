#include <array>
#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
const int INF=63;
struct State{int a,b;};
vector<State> st;
int ix[6][5],tr[16][16];
int d=3,p=3;
int val(Key x,int i){return (x>>(6*i))&63;}
Key mergeprof(Key x,Key y){int z[16],v[16],w[16];int k=st.size();for(int i=0;i<k;i++){z[i]=INF;v[i]=val(x,i);w[i]=val(y,i);}for(int i=0;i<k;i++)if(v[i]!=INF)for(int j=0;j<k;j++)if(w[j]!=INF&&tr[i][j]>=0){int t=tr[i][j];z[t]=min(z[t],v[i]+w[j]);}Key out=0;for(int i=0;i<k;i++)out|=(Key)z[i]<<(6*i);return out;}
int gamma(Key x){int k=INF;for(int i=0;i<(int)st.size();i++)if(st[i].b==-1)k=min(k,val(x,i));return k;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):27;assert(N>=1&&N<63);for(int a=0;a<=d+1;a++)for(int b=-1;b<d;b++)if((b==-1&&a<=d)||(b>=0&&a+b>d)){ix[a][b+1]=st.size();st.push_back({a,b});}cerr<<"states "<<st.size()<<"\n";int k=st.size();assert(k==10);for(int i=0;i<k;i++)for(int j=0;j<k;j++){int a=st[i].a,b=st[i].b,u=min(d+1,st[j].a+1),z=st[j].b<0?-1:st[j].b+1;tr[i][j]=-1;if(a+u<=p)continue;if(b>=0&&b+u<=d)b=-1;if(z>=0&&z+a<=d)z=-1;int m=min(a,u),r=max(b,z);if(r<d){assert((r==-1&&m<=d)||(r>=0&&m+r>d));tr[i][j]=ix[m][r+1];}}vector<vector<Key>> all(N+1);Key init=0;for(int i=0;i<k;i++){int v=INF;if(st[i].a==0&&st[i].b==-1)v=1;if(st[i].a==d+1&&st[i].b==0)v=0;init|=(Key)v<<(6*i);}all[1]={init};cout<<"1 profiles 1 pairs 0 gamma 1 violation 0"<<endl;for(int n=2;n<=N;n++){unordered_set<Key> s;uint64_t pairs=0;for(int a=1;a<n;a++){pairs+=(uint64_t)all[a].size()*all[n-a].size();for(Key x:all[a])for(Key y:all[n-a])s.insert(mergeprof(x,y));}all[n]=vector<Key>(s.begin(),s.end());int g=0;for(Key x:all[n])g=max(g,gamma(x));int t=n+d+1-d*g;bool bad=t<0||t*t<4*n;assert(n>27||(bad==(n==27)));cout<<n<<" profiles "<<s.size()<<" pairs "<<pairs<<" gamma "<<g<<" violation "<<bad<<endl;}}
