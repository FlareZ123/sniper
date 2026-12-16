#include <algorithm>
#include <array>
#include <cassert>
#include <cstring>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using S=string;
const vector<S> B={
"01210212021012021201210","012102120210201021201210",
"0121021202102012021201210","01210212021020121021201210",
"0121021201210","012102010212021012021201210",
"0121020102120210121021201210","01210201021201210212010201210",
"012102010212012102012021201210","0121021201020120210201021201210",
"01210212021020102101201021201210","012102010212021012102012021201210",
"0121020102120121020120212010201210","01210201021201210212021012021201210"};
vector<S> h[3];
S shift(S s,int c){for(char &x:s)x='0'+(x-'0'+c)%3;return s;}
bool sf(const S&s){int n=s.size();for(int d=1;2*d<=n;d++)for(int i=0;i+2*d<=n;i++)if(!memcmp(s.data()+i,s.data()+i+d,d))return false;return true;}
vector<S> ctx[30];
const vector<S>& words(int m){assert(m>=0&&m<30);auto &v=ctx[m];if(!v.empty())return v;if(m==0){v={""};return v;}for(auto s:words(m-1))for(char c='0';c<='2';c++){S t=s+c;if(sf(t))v.push_back(t);}return v;}
// All squares spanning both the first and last blocks of s. Shorter spans are tested at smaller k.
bool cross(const S&s,int b,int e){int n=s.size();for(int i=0;i<b;i++)for(int d=max(1,(e-i+2)/2);i+2*d<=n;d++)if(s[i]==s[i+d]&&!memcmp(s.data()+i,s.data()+i+d,d))return false;return true;}
void family(){for(auto v:B){assert(sf(v));for(int c=0;c<3;c++)h[c].push_back(shift(v,c));}long long ct=0;for(int k=2;k<=5;k++){for(auto a:words(k))if(a[0]=='0'){
 auto go=[&](auto&&self,int i,const S&s,int b)->void{for(auto &v:h[a[i]-'0']){S t=s+v;if(i==k-1){ct++;assert(cross(t,b,s.size()));}else self(self,i+1,t,i==0?(int)v.size():b);}};go(go,0,"",0);}}
 assert(ct==5620104);cout<<"morphism tests "<<ct<<"\n";}
struct P{int pos,mask;};
bool possible(const S&s,const vector<P>&pat,int D,int over){int end=D+pat.back().pos;vector<int> state={0};for(char c:s){vector<int> next;vector<char> seen(end+1);for(int start:state)for(auto &w:h[c-'0']){int stop=start+w.size();bool ok=true;for(auto p:pat){int pos=D+p.pos;if(start<=pos&&pos<stop&&!(p.mask>>(w[pos-start]-'0')&1)){ok=false;break;}}if(!ok)continue;if(stop>end){if(stop-end-1<=over)return true;continue;}if(!seen[stop]){seen[stop]=1;next.push_back(stop);}}state=move(next);if(state.empty())return false;}return false;}
long long tested=0;
void check(int over,int G,const vector<P>&pat){int D0=G-over-1;assert(D0>=0);for(int D=D0;D<D0+13;D++){int m=(D+pat.back().pos+13)/13;for(auto&s:words(m)){tested++;assert(possible(s,pat,D,over));}}}
int main(){family();
 const int P[]={40,42,45,45,44,41,41,41,40,40,35,36,36,36,33,32,31,31,30,29,28,27,27,27};
 const int F[]={29,24,26,25,24,23,22,22,22,22,22,22,21,20,20,20,20,20,20,20,20,20};
 const int T[]={47,42,41,42,42,39,36,34,36,32,29,29,29,25,29,29,22,21,20,22,20,20,20,20,20,20};
 check(8,25,{{0,1}});for(int d=1;d<=24;d++){assert(d+P[d-1]<=51);for(int b=0;b<3;b++)if(d>1||b!=0)check(8,P[d-1],{{0,1},{d,1<<b}});}
 check(10,27,{{0,1}});check(10,23,{{0,6}});
 for(int d=1;d<=22;d++)for(int b=0;b<3;b++)check(10,F[d-1],{{0,6},{d,7^(1<<b)}});
 for(int d=1;d<=26;d++){assert(2*d+T[d-1]<=72);for(int a=0;a<3;a++)for(int b=0;b<3;b++)check(10,T[d-1],{{0,7^(1<<a)},{d,1},{2*d,7^(1<<b)}});}
 for(int b=1;b<23;b++)assert(max(27,(72-b+1)/2)>=F[b-1]);
 long long count=0;for(int p=51;p<364;p++)for(int q=max(p,72);q<19*p;q++)if(gcd(p,q)==1&&!(p>=331&&q>=364))count++;
 assert(count==582181);cout<<"reachability tests "<<tested<<"\nnew pairs "<<count<<"\n";
}
