#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using V=array<int,4>;
const int N=625;
V vs[N]; int dotp[N][N],inv[5]={0,1,3,2,4};
int enc(V v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
int norm(V v){for(int a:v)if(a){for(int &b:v)b=b*inv[a]%5;return enc(v);}return 0;}
int weight(V v){int s=0;for(int a:v)s+=a!=0;return s;}
int dot(V a,V b){int s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s%5;}
struct Span{V p[4]={};int r=0;void add(V v){for(int i=0;i<4;i++)if(v[i]){if(p[i][i]){int k=v[i];for(int j=i;j<4;j++)v[j]=(v[j]+25-k*p[i][j])%5;}else{int k=inv[v[i]];for(int j=i;j<4;j++)v[j]=v[j]*k%5;p[i]=v;r++;return;}}}bool has(V v)const{for(int i=0;i<4;i++)if(v[i]){if(!p[i][i])return false;int k=v[i];for(int j=i;j<4;j++)v[j]=(v[j]+25-k*p[i][j])%5;}return true;}};
vector<int> fs, aff[2];
using E=vector<pair<int,int>>;
uint64_t cases[2]={},capbad[2]={},q6bad[2]={},noanchor[2]={},yes[2]={};
ofstream out;
bool cap_add(const E&e,int v){V x=vs[v];for(int i=0;i<(int)e.size();i++){if(e[i].first==v)continue;Span s;s.add(vs[e[i].first]);if(s.has(x))return false;for(int j=0;j<i;j++){if(e[j].first==v)continue;Span t=s;t.add(vs[e[j].first]);if(t.has(x))return false;}}return true;}
bool adaptive(const vector<int>&w,int lambda,int del,int anchor){Span s;for(int i=0;i<(int)fs.size();i++)if(w[i]-(del && dotp[fs[i]][del]!=0)+(anchor && dotp[fs[i]][anchor]!=0)<=4){s.add(vs[fs[i]]);if(s.has(vs[lambda]))return true;}return false;}
void handle(E e,int typ){cases[typ]++;sort(e.begin(),e.end());Span span;for(auto [v,k]:e)span.add(vs[v]);if(span.r<3||(typ==1&&span.r!=4))return;int lambda=typ==0?31:156;vector<int>w;for(int f:fs){int n=0;for(auto[v,k]:e)n+=k*(dotp[f][v]!=0);w.push_back(n);}if(!adaptive(w,lambda,0,0)){cerr<<"normalization error\n";abort();}for(auto [v,k]:e)if(!adaptive(w,lambda,v,0)){q6bad[typ]++;return;}
 vector<int> anchors;for(int v:aff[typ]){bool ok=true;for(auto[x,k]:e)if(!adaptive(w,lambda,x,v)){ok=false;break;}if(ok)anchors.push_back(v);}if(anchors.empty()){noanchor[typ]++;return;}yes[typ]++;out<<typ<<" "<<span.r<<" "<<e.size();for(auto[v,k]:e)out<<" "<<v<<":"<<k;out<<" ;";for(int v:anchors)out<<" "<<v;out<<"\n";
}
void rec4(E&e,int start,int remaining,V cap){if(!remaining){handle(e,1);return;}int s=0;for(int x:cap)s+=x;if(s<2*remaining)return;for(int i=start;i<(int)aff[1].size();i++){int v=aff[1][i];V a=vs[v];int w=weight(a);if(w<2)continue;int m=min(remaining,4);for(int j=0;j<4;j++)if(a[j])m=min(m,cap[j]);if(!m||!cap_add(e,v))continue;for(int k=1;k<=m;k++){V c=cap;for(int j=0;j<4;j++)if(a[j])c[j]-=k;if(s-w*k<2*(remaining-k))continue;e.push_back({v,k});rec4(e,i+1,remaining-k,c);e.pop_back();}}}
void run4(){int unit[4]={1,5,25,125};for(int a=4;a>=0;a--)for(int b=a;b>=0;b--)for(int c=b;c>=0;c--)for(int d=c;d>=0;d--){V m={a,b,c,d};int sum=a+b+c+d;if(sum<6||sum>11)continue;E e;V cap;for(int i=0;i<4;i++){cap[i]=4-m[i];if(m[i])e.push_back({unit[i],m[i]});}rec4(e,0,11-sum,cap);} }
void rec3(E&e,int i,V sizes,int mixed){if(i==3){if(mixed==0)handle(e,0);else{for(int v:aff[0]){V a=vs[v];if(a[0]&&a[1]&&!a[2]&&cap_add(e,v)){e.push_back({v,1});handle(e,0);e.pop_back();}}}return;}int u=i==0?1:i==1?5:25,n=sizes[i];if(cap_add(e,u)){e.push_back({u,n});rec3(e,i+1,sizes,mixed);e.pop_back();}for(int a=(n+1)/2;a<n;a++)for(int t=1;t<=4;t++){int v=u+125*t;if(!cap_add(e,u))continue;e.push_back({u,a});if(cap_add(e,v)){e.push_back({v,n-a});rec3(e,i+1,sizes,mixed);e.pop_back();}e.pop_back();}}
int main(int argc,char**argv){for(int n=0;n<N;n++){int a=n;for(int i=0;i<4;i++){vs[n][i]=a%5;a/=5;}}for(int a=0;a<N;a++)for(int b=0;b<N;b++)dotp[a][b]=dot(vs[a],vs[b]);for(int i=1;i<N;i++){if(norm(vs[i])==i)fs.push_back(i);if(dotp[31][i]==1)aff[0].push_back(i);if(dotp[156][i]==1)aff[1].push_back(i);}assert(fs.size()==156);assert(aff[0].size()==125&&aff[1].size()==125);out.open("fiber11_survivors.txt");E e;rec3(e,0,{4,4,3,0},0);rec3(e,0,{3,3,4,0},1);cerr<<"r3 done cases "<<cases[0]<<" q6bad "<<q6bad[0]<<" noanchor "<<noanchor[0]<<" yes "<<yes[0]<<"\n";run4();cerr<<"r4 done cases "<<cases[1]<<" q6bad "<<q6bad[1]<<" noanchor "<<noanchor[1]<<" yes "<<yes[1]<<"\n";return 0;
}
