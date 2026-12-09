#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t;
U parse(const string&s){U x=0; for(char c:s){assert(c>='0'&&c<='9');assert(x<=(~U(0)-(c-'0'))/10);x=10*x+(c-'0');}return x;}
string fmt(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Task{unsigned k,c;U A,B,D;uint64_t q,lo,hi;string ps;};
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);vector<Task>T;unsigned k,c;string sa,sb,sd,ps;uint64_t q;uint64_t maxhi=0;while(cin>>k>>c>>sa>>sb>>sd>>q>>ps){U A=parse(sa),B=parse(sb),D=parse(sd);assert(c&&B<=~U(0)/4&&A<=~U(0)/c);assert(4*B>c*A&&D==4*B-c*A);U L=max(U(q)+1,2*B/D+1),H=(4*B-1)/D;if(L>H)continue;assert(H<=1000000000ULL);assert(2*B<=~U(0)/H);T.push_back({k,c,A,B,D,q,(uint64_t)L,(uint64_t)H,ps});maxhi=max(maxhi,(uint64_t)H);}vector<bool>s(maxhi+1,true);s[0]=false;if(maxhi>=1)s[1]=false;for(uint64_t p=2;p<=maxhi/p;++p)if(s[p])for(uint64_t x=p*p;x<=maxhi;x+=p)s[x]=false;vector<uint32_t>P;for(uint64_t p=2;p<=maxhi;++p)if(s[p])P.push_back(p);uint64_t trials=0,hits=0;for(auto&t:T){auto it=lower_bound(P.begin(),P.end(),t.lo),end=upper_bound(P.begin(),P.end(),t.hi);for(;it!=end;++it){uint64_t x=*it;++trials;U den=t.D*x-2*t.B,num=2*t.B*x-t.B-1;assert(den>0);if(num%den)continue;U y=num/den;if(y<=x)continue;++hits;cout<<"PAIR "<<t.k<<' '<<t.c<<' '<<t.ps<<','<<x<<','<<fmt(y)<<'\n';}}cout<<"DONE "<<T.size()<<' '<<maxhi<<' '<<trials<<' '<<hits<<'\n';}
