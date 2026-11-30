#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
using namespace std;
using P=array<int,11>; // F=0,1,2; A=(0,1),(0,2),(1,0),(1,2),(2,0),(2,1); D=9,10
int H(int k){return k>=5?27:k==4?23:7*k;}
int id[3][3]={{-1,3,4},{5,-1,6},{7,8,-1}};
vector<array<int,11>> S;
long long total=0,reps=0;map<int,long long>F;
P p;
void check(){total++;F[p[0]+p[1]+p[2]]++;for(auto q:S){P t;for(int i=0;i<11;i++)t[i]=p[q[i]];if(t<p)return;}reps++;for(auto k:p)cout<<k<<' ';cout<<'\n';}
void done(int a,int d){if(H(p[9])+a<27||H(p[10])+a<27)return;
 int rem=72-3*(a+d);array<int,3>lo{};
 for(int i=0;i<3;i++){for(int k=0;k<=27;k++)if(H(k)+p[3+2*i]+p[4+2*i]>=27){lo[i]=k;break;}
 for(int j=0;j<3;j++)if(j!=i){int k=3-i-j;lo[i]=max(lo[i],27-H(p[id[i][j]])-p[id[i][k]]-p[id[j][i]]-d);}}
 if(lo[0]+lo[1]+lo[2]>rem)return;
 for(p[0]=lo[0];p[0]<=min(27,rem-lo[1]-lo[2]);p[0]++)for(p[1]=lo[1];p[1]<=min(27,rem-p[0]-lo[2]);p[1]++){p[2]=rem-p[0]-p[1];if(p[2]<=27)check();}}
void rec(int i,int a,int d){if(i==9){done(a,d);return;}for(p[i]=0;p[i]<=24-a-d;p[i]++)rec(i+1,a+p[i],d);}
int main(){array<int,3> q{0,1,2};do{for(int sw=0;sw<2;sw++){P r;for(int i=0;i<3;i++)r[i]=q[i];for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)r[id[i][j]]=id[q[i]][q[j]];r[9]=9+sw;r[10]=10-sw;S.push_back(r);}}while(next_permutation(q.begin(),q.end()));
for(p[9]=0;p[9]<=24;p[9]++)for(p[10]=0;p[10]<=24-p[9];p[10]++)rec(3,0,p[9]+p[10]);cerr<<"total="<<total<<" reps="<<reps<<" f:";for(auto [k,v]:F)cerr<<' '<<k<<':'<<v;cerr<<'\n';}
