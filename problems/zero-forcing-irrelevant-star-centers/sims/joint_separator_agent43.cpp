#include <algorithm>
#include <cstdint>
#include <iostream>
#include <random>
#include <cassert>
#include <string>
#include <vector>
using namespace std;using U=uint64_t;
struct Fort{U base;vector<int> s;};
void edge(vector<U>&a,int u,int v){a[u]|=1ull<<v;a[v]|=1ull<<u;}
vector<U> make(int k,int h,int e,int m,U b,U inside,U ports,U ext,U extports){vector<U>a(k+e+h*m);int j=0;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++,j++)if(b>>j&1)edge(a,u,v);j=0;for(int u=0;u<e;u++)for(int v=u+1;v<e;v++,j++)if(ext>>j&1)edge(a,k+u,k+v);for(int u=0;u<e;u++)for(int v=0;v<k;v++)if(extports>>(u*k+v)&1)edge(a,k+u,v);for(int c=0;c<m;c++){int p=k+e+c*h;j=0;for(int u=0;u<h;u++)for(int v=u+1;v<h;v++,j++)if(inside>>j&1)edge(a,p+u,p+v);for(int u=0;u<h;u++)for(int v=0;v<k;v++)if(ports>>(u*k+v)&1)edge(a,p+u,v);}return a;}
bool con(int h,U in){if(h<=1)return true;vector<U>a(h);int j=0;for(int u=0;u<h;u++)for(int v=u+1;v<h;v++,j++)if(in>>j&1)edge(a,u,v);U s=1,last=0;while(s!=last){last=s;for(int u=0;u<h;u++)if(s>>u&1)s|=a[u];}return s==(1u<<h)-1;}
bool forces(const vector<U>&a,U white,U all){while(white){bool hit=false;U blue=all^white;while(blue){int v=__builtin_ctzll(blue);blue&=blue-1;U n=a[v]&white;if(n&&!(n&(n-1))){white^=n;hit=true;break;}}if(!hit)return false;}return true;}
bool ismin(const vector<U>&a,U s,U all){if(!s)return false;U t=all^s;while(t){int i=__builtin_ctzll(t);t&=t-1;if(__builtin_popcountll(s&a[i])==1)return false;}t=s;while(t){U v=t&-t;t^=v;if(!forces(a,s^v,all))return false;}return true;}
void rec(const vector<U>&a,int k,int e,int h,int m,vector<int>&s,int lo,U mask,vector<Fort>&out){int c=s.size();if(c==m){U all=(1ull<<a.size())-1;for(U b=0;b<(1ull<<(k+e));b++)if(ismin(a,mask|b,all))out.push_back({b,s});return;}for(int x=lo;x<(1<<h);x++){s.push_back(x);rec(a,k,e,h,m,s,x,mask|(U(x)<<(k+e+c*h)),out);s.pop_back();}}
vector<Fort> mf(const vector<U>&a,int k,int e,int h,int m){vector<Fort>out;vector<int>s;rec(a,k,e,h,m,s,0,0,out);return out;}
bool match(const vector<int>&s,const vector<int>&t,int i,U used){if(i==(int)s.size())return true;for(int j=0;j<(int)t.size();j++)if(!(used>>j&1)&&(s[i]&t[j])==s[i]&&match(s,t,i+1,used|(1ull<<j)))return true;return false;}
bool in(U b,vector<int>s,const vector<Fort>&f){sort(s.begin(),s.end(),[](int a,int b){return __builtin_popcount(a)>__builtin_popcount(b);});for(auto&t:f)if((t.base&b)==b&&match(s,t.s,0,0))return true;return false;}
bool project_fail(const Fort&f,const vector<Fort>&g,int q,int i,vector<int>&marks){if((int)marks.size()==q)return !in(f.base,marks,g);if((int)f.s.size()-i<q-(int)marks.size())return false;for(int j=i;j<(int)f.s.size();j++){if(j>i&&f.s[j]==f.s[j-1])continue;marks.push_back(f.s[j]);if(project_fail(f,g,q,j+1,marks))return true;marks.pop_back();}return false;}
long checked=0;bool test(int k,int h,int e,int m,int q,U b,U in,U p,U ex,U ep){auto a=make(k,h,e,m,b,in,p,ex,ep),aa=make(k,h,e,m+1,b,in,p,ex,ep);auto f=mf(a,k,e,h,m),g=mf(aa,k,e,h,m+1);checked++;for(int d=0;d<2;d++)for(auto&s:(d?g:f)){vector<int>marks;if(!project_fail(s,d?f:g,q,0,marks))continue;cout<<"FAIL k="<<k<<" h="<<h<<" e="<<e<<" m="<<m<<" b="<<b<<" in="<<in<<" p="<<p<<" ex="<<ex<<" ep="<<ep<<" dir="<<d<<" base="<<s.base<<" marks=";for(int x:marks)cout<<x<<",";cout<<" checked="<<checked<<"\n";return true;}return false;}
int main(int argc,char**argv){
if(argc>1&&string(argv[1])=="--sharp"){
 for(int q=2;q<=5;q++){int k=2,h=4,e=0,m=q+1;vector<int> marks(q,3);
 auto a=make(k,h,e,m,0,13,155,0,0),b=make(k,h,e,m+1,0,13,155,0,0);
 auto f=mf(a,k,e,h,m),g=mf(b,k,e,h,m+1);
 assert(!in(3,marks,f)&&in(3,marks,g));cout<<"sharp q="<<q<<" m="<<m<<" -> "<<m+1<<" PASS\n";
 }return 0;}
int k=argc>1?atoi(argv[1]):2,m=argc>2?atoi(argv[2]):k+1,q=argc>3?atoi(argv[3]):m-1,trial=argc>4?atoi(argv[4]):30000,maxh=argc>5?atoi(argv[5]):3;mt19937 rng(141414);for(int h=1;h<=3;h++)for(U b=0;b<(1ull<<(k*(k-1)/2));b++)for(U in=0;in<(1ull<<(h*(h-1)/2));in++)if(con(h,in))for(U p=1;p<(1ull<<(k*h));p++){if(test(k,h,0,m,q,b,in,p,0,0))return 0;}cerr<<"exhaustive checked="<<checked<<"\n";for(int i=0;i<trial;i++){int h=1+rng()%maxh,e=rng()%4;if(k+e+(m+1)*h>63)continue;U b=rng()%(1ull<<(k*(k-1)/2)),in;do{in=rng()%(1ull<<(h*(h-1)/2));}while(!con(h,in));U p=1+rng()%((1ull<<(k*h))-1),ex=rng()%(1ull<<(e*(e-1)/2)),ep=rng()%(1ull<<(e*k));if(test(k,h,e,m,q,b,in,p,ex,ep))return 0;}cerr<<"PASS checked="<<checked<<"\n";}
