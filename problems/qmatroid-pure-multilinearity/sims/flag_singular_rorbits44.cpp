#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint16_t;
int act(U m,int x){int y=0;for(int j=0;j<4;j++)if(x>>j&1)y^=(m>>(4*j))&15;return y;}
U mm(U a,U b){U m=0;for(int j=0;j<4;j++)m|=act(a,(b>>(4*j))&15)<<(4*j);return m;}
U tr(U m){U r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1)r|=1<<(4*j+i);return r;}
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&4)a^=7;}return c;}
int rankof[65536];U inv[65536];vector<U> gl;
array<U,7> rspan(U a,U b,U c){array<U,7>s{a,b,c,U(a^b),U(a^c),U(b^c),U(a^b^c)};sort(s.begin(),s.end());return s;}
int main(int argc,char**argv){assert(argc==3);int k=atoi(argv[1]);FILE* f=fopen(argv[2],"r");assert(f);for(int m=0;m<65536;m++){int n=0;for(int x=0;x<16;x++)n+=!act(m,x);rankof[m]=4-__builtin_ctz(n);if(n==1){gl.push_back(m);for(int j=0;j<4;j++)for(int x=1;x<16;x++)if(act(m,x)==(1<<j))inv[m]|=x<<(4*j);}}
 U line[5]{};for(int i=0;i<5;i++){int a=i==4?0:1,b=i==4?1:i;for(int t=1;t<=3;t++)line[i]|=1<<(mul(a,t)|(mul(b,t)<<2));}
 map<array<int,5>,vector<U>> gr;for(U m:gl){array<int,5> per{};bool ok=true;for(int i=0;i<5;i++){U img=0;for(int x=1;x<16;x++)if(line[i]>>x&1)img|=1<<act(m,x);per[i]=-1;for(int j=0;j<5;j++)if(line[j]==img)per[i]=j;if(per[i]<0||(i<k)!=(per[i]<k))ok=false;}if(ok)gr[per].push_back(m);}vector<pair<U,U>> group;for(auto &[a,aa]:gr)for(auto &[b,bb]:gr){bool ok=true;for(int i=0;i<k;i++)if(a[i]!=b[i])ok=false;if(ok)for(U x:aa)for(U y:bb)group.push_back({y,inv[x]});}
 int idx,os,st;while(fscanf(f,"%d %d %d",&idx,&os,&st)==3){vector<U>B(32);for(auto&m:B){unsigned x;assert(fscanf(f,"%u",&x)==1);m=x;}vector<U> Bb,sp{0};for(U m:B)if(find(sp.begin(),sp.end(),m)==sp.end()){Bb.push_back(m);int n=sp.size();for(int j=0;j<n;j++)sp.push_back(sp[j]^m);}assert(Bb.size()==5);
 vector<pair<U,U>> stab;for(auto [l,r]:group){auto d=B;for(U &m:d)m=mm(mm(l,m),r);sort(d.begin(),d.end());if(d==B)stab.push_back({tr(inv[l]),tr(inv[r])});}assert(stab.size()==st);
 bool good[65536]{};vector<U> D;for(U m:gl){bool ok=true;for(U b:Bb)if(__builtin_parity(m&b)){ok=false;break;}if(ok){good[m]=true;D.push_back(m);}}
 set<array<U,7>> all;for(U a:D)for(U b:D){if(b<=a||b>(a^b)||!good[a^b])continue;for(U c:D){if(c<=b||c>(c^a)||c>(c^b)||c>(c^a^b))continue;if(!good[c^a]||!good[c^b]||!good[c^a^b])continue;all.insert(rspan(a,b,c));}}int nall=all.size(),nr=0,total=0;while(!all.empty()){auto r=*all.begin();int cnt=0,st2=0;for(auto [l,q]:stab){auto s=r;for(U&m:s)m=mm(mm(l,m),q);sort(s.begin(),s.end());for(U m:s)assert(good[m]);cnt+=all.erase(s);st2+=(s==r);}assert(cnt*st2==stab.size());total+=cnt;U a=r[0],b=r[1],c=0;for(U x:r)if(x!=a&&x!=b&&x!=(a^b)){c=x;break;}assert(c);printf("%d %d %d %d %d %u %u %u",k,idx,nr++,cnt,st2,a,b,c);for(U b:Bb)printf(" %u",b);puts("");}assert(total==nall);fprintf(stderr,"k=%d B=%d invertibles=%zu R=%d orbits=%d\n",k,idx,D.size(),nall,nr);}
}
