#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <algorithm>
using namespace std;
using U=__uint128_t;
constexpr int Q=7,P=343;
array<int,3> coord(int p){return {p/49,p/7%7,p%7};}
int id(array<int,3>a){return 49*a[0]+7*a[1]+a[2];}
int rot(int p){auto a=coord(p);return id({a[1],a[2],a[0]});}
int oid[P];vector<vector<int>> orbit;
U B[119][119],FULL;
vector<int> fix,trip,chosen;uint64_t leaves;bool done;
void line(U &s,int a,int b){auto x=coord(a),y=coord(b);for(int t=0;t<Q;t++){array<int,3> z;for(int k=0;k<3;k++)z[k]=(x[k]+t*(y[k]-x[k]+7))%7;s|=U(1)<<oid[id(z)];}}
void init(){fill(oid,oid+P,-1);for(int p=0;p<P;p++)if(oid[p]<0){vector<int> v;int q=p;do{oid[q]=orbit.size();v.push_back(q);q=rot(q);}while(q!=p);orbit.push_back(v);}assert(orbit.size()==119);FULL=(U(1)<<119)-1;for(int i=0;i<119;i++){(orbit[i].size()==1?fix:trip).push_back(i);for(int j=0;j<=i;j++){U s=(U(1)<<i)|(U(1)<<j);for(int a:orbit[i])for(int b:orbit[j])if(a!=b)line(s,a,b);B[i][j]=B[j][i]=s;}}}
U add(U s,int i){s|=B[i][i];for(int j:chosen)s|=B[i][j];return s;}
void rec(int start,int left,U s){if(done)return;if(!left){leaves++;if(s==FULL){done=true;cout<<"FOUND ";for(int i:chosen){cout<<"{";for(int p:orbit[i]){auto a=coord(p);cout<<a[0]<<a[1]<<a[2]<<",";}cout<<"} ";}cout<<"\n";}return;}for(int k=start;k+left<=(int)trip.size();k++){int i=trip[k];U t=add(s,i);chosen.push_back(i);rec(k+1,left-1,t);chosen.pop_back();if(done)return;}}
int main(){init();for(int size=13;size<=14&&!done;size++){leaves=0;for(int f=0;f<=7&&!done;f++){if(f>size||(size-f)%3)continue;int r=(size-f)/3;for(int mask=0;mask<128&&!done;mask++){if(__builtin_popcount(mask)!=f||(f&&!(mask&1)))continue;U s=0;chosen.clear();for(int k=0;k<7;k++)if(mask>>k&1){int i=fix[k];s=add(s,i);chosen.push_back(i);}rec(0,r,s);}cerr<<"size "<<size<<" fixed "<<f<<" leaves so far "<<leaves<<"\n";}cout<<"size "<<size<<" tested "<<leaves<<" done "<<done<<endl;if(size==13)assert(!done&&leaves==10775436);if(size==14)assert(done);}}
