#include <bits/stdc++.h>
using namespace std;
int md(int a){a%=17;return a<0?a+17:a;}int pw(int a,int k){int b=1;while(k--){b=b*a%17;}return b;}int inv(int a){assert(a);return pw(a,15);}int sq[]={1,2,4,8,9,13,15,16};
using V2=array<int,3>;using V4=array<int,5>;using V6=array<int,7>;using V8=array<int,9>;using Vec=array<int,2>;Vec uv(int t){return t==17?Vec{0,1}:Vec{1,t};}
template<size_t K>array<int,K> ray(int t){array<int,K>a{};auto v=uv(t);for(int i=0;i<(int)K;i++)a[i]=pw(v[0],K-1-i)*pw(v[1],i)%17;return a;}
struct Orb{int t,c;V2 m2;V4 m4;V6 m6;V8 m8;};struct Prof{array<uint8_t,8> ids;int m4;V6 m6;V8 m8;};struct Half{uint64_t key;uint32_t ids;bool operator<(const Half& b)const{return key<b.key;}};
int f,r,s,b;int used(int t){return t<17&&(pw(t,4)==1||(f==5&&t==0));}int g(int t){auto v=uv(t);return md(pw(v[1],4)-pw(v[0],4))*(f==5?v[1]:1)%17;}int tr(int t){return t==17?17:t*r%17;}
vector<Orb> orbs;vector<Prof> prof;int oid[18][17];vector<vector<int>> maps;
uint64_t negkey(uint64_t a,int n){uint64_t b=0;for(int i=0;i<n;i++){int x=(a>>(5*i))&31;b|=uint64_t(x?17-x:0)<<(5*i);}return b;}
vector<Prof> enumerate(){
 vector<int> forb;int d=6-f;
 for(int i=0;i<7;i++){bool ok=0;for(int j=0;j<=d;j++)if(pw(r,j+(f==5))==pw(b,6)*pw(s,i)%17)ok=1;if(!ok)forb.push_back(i);}
 int n=orbs.size();vector<vector<int>> key(n);for(int i=0;i<n;i++){for(auto a:orbs[i].m2)key[i].push_back(a);for(int j=0;j<5;j++)if(f==5||j!=2)key[i].push_back(orbs[i].m4[j]);for(int j:forb)key[i].push_back(orbs[i].m6[j]);}int nk=key[0].size();assert(nk<=12);
 vector<Half> h;h.reserve(7000000);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){uint64_t z=0;for(int a=0;a<nk;a++)z|=uint64_t((key[i][a]+key[j][a]+key[k][a]+key[l][a])%17)<<(5*a);h.push_back({z,uint32_t(i|(j<<8)|(k<<16)|(l<<24))});}sort(h.begin(),h.end());
 long long matches=0;vector<Prof> res;for(size_t i=0;i<h.size();){size_t ie=i+1;while(ie<h.size()&&h[ie].key==h[i].key)ie++;uint64_t c=negkey(h[i].key,nk);
  if(c>=h[i].key){auto jt=lower_bound(h.begin(),h.end(),Half{c,0});if(jt!=h.end()&&jt->key==c){size_t j=jt-h.begin(),je=j+1;while(je<h.size()&&h[je].key==c)je++;matches+=(ie-i)*(je-j);
   for(size_t a=i;a<ie;a++)for(size_t k=j;k<je;k++){uint32_t x=h[a].ids,y=h[k].ids;if((x>>24)>=(y&255)&&(y>>24)>=(x&255))continue;if(c==h[i].key&&(x>>24)>=(y&255))continue;if((y>>24)<(x&255))swap(x,y);
    Prof p{};for(int q=0;q<4;q++){p.ids[q]=(x>>(8*q))&255;p.ids[q+4]=(y>>(8*q))&255;}if(orbs[p.ids[0]].t==orbs[p.ids[7]].t)continue;
    for(int z:p.ids){p.m4=(p.m4+orbs[z].m4[2])%17;for(int m=0;m<7;m++)p.m6[m]=(p.m6[m]+orbs[z].m6[m])%17;for(int m=0;m<9;m++)p.m8[m]=(p.m8[m]+orbs[z].m8[m])%17;}res.push_back(p);
   }
  }}i=ie;
 }return res;
}
vector<int> weights(vector<int> a,int t){vector<int>w;auto u=uv(t);for(int i=0;i<(int)a.size();i++){auto v=uv(a[i]);int num=1,den=1;for(int j=0;j<(int)a.size();j++)if(j!=i){auto s=uv(a[j]);num=num*md(s[0]*u[1]-s[1]*u[0])%17;den=den*md(s[0]*v[1]-s[1]*v[0])%17;}w.push_back(num*inv(den)%17);}return w;}
template<size_t K>uint64_t enc(array<int,K>a){uint64_t z=0;for(int x:a)z=z*17+x;return z;}
Prof transform(Prof p,int u){for(auto &z:p.ids)z=maps[u][z];sort(p.ids.begin(),p.ids.end());p.m4=0;p.m6={};p.m8={};for(int z:p.ids){p.m4=(p.m4+orbs[z].m4[2])%17;for(int m=0;m<7;m++)p.m6[m]=(p.m6[m]+orbs[z].m6[m])%17;for(int m=0;m<9;m++)p.m8[m]=(p.m8[m]+orbs[z].m8[m])%17;}return p;}
struct Key{uint64_t a,c;bool operator==(const Key& b)const{return a==b.a&&c==b.c;}};struct Hash{size_t operator()(Key a)const{return a.a*1000000007ull+a.c;}};
void solve(){
 orbs.clear();memset(oid,-1,sizeof(oid));for(int t=0;t<18;t++)if(!used(t))for(int c:sq){Orb o{t,c,ray<3>(t),ray<5>(t),ray<7>(t),ray<9>(t)};for(auto &x:o.m2)x=x*c%17;for(auto &x:o.m4)x=x*c*c%17;for(auto &x:o.m6)x=x*c*c*c%17;for(auto &x:o.m8)x=x*pw(c,4)%17;oid[t][c]=orbs.size();orbs.push_back(o);}
 maps.assign(18,vector<int>(orbs.size()));for(int u=0;u<18;u++)for(int z=0;z<(int)orbs.size();z++){int t=orbs[z].t,v=t==17?17:t*s%17;int scale=b*(t==17?s:1)%17*inv(u==17?r:1)%17;int c=orbs[z].c*scale*scale%17;maps[u][z]=oid[v][c];assert(maps[u][z]>=0);}
 prof=enumerate();vector<int> unused,reps;for(int u=0;u<18;u++)if(!used(u)){unused.push_back(u);int w=u,mi=u;for(int k=0;k<4;k++){mi=min(mi,w);w=tr(w);}if(mi==u)reps.push_back(u);}assert(reps.size()==(f==4?5:4));
 vector<vector<int>> dom(18);vector<array<unordered_map<Key,vector<int>,Hash>,17>> look(18);for(int u:reps)for(int i=0;i<(int)prof.size();i++){auto &p=prof[i];if(tr(u)==u&&transform(p,u).ids!=p.ids)continue;int c=p.m4*inv(g(u))%17;dom[u].push_back(i);look[u][c][{enc(p.m6),enc(p.m8)}].push_back(i);}
 int u0=-1;for(int u:reps)if(tr(u)!=u){u0=u;break;}assert(u0>=0);vector<int> orbit;for(int u=u0;;){orbit.push_back(u);u=tr(u);if(u==u0)break;}assert(orbit.size()==4);
 long long anchors=0,passes=0;int d6=6-f,d8=8-f;vector<int> base6(orbit.begin(),orbit.begin()+d6+1);vector<int> base8=orbit;if(f==4)base8.push_back(0);assert((int)base8.size()==d8+1);
 vector<vector<int>> w6(18),w8(18);for(int u:unused){w6[u]=weights(base6,u);w8[u]=weights(base8,u);for(int j=0;j<=d6;j++)w6[u][j]=w6[u][j]*g(u)%17*inv(g(base6[j]))%17;for(int j=0;j<=d8;j++)w8[u][j]=w8[u][j]*g(u)%17*inv(g(base8[j]))%17;}
 for(int i:dom[u0]){auto p=prof[i];int c=p.m4*inv(g(u0))%17;array<Prof,18> a;int u=u0;for(int k=0;k<4;k++){a[u]=p;p=transform(p,u);u=tr(u);}assert(p.ids==a[u0].ids);
  vector<int> fixed=f==4?dom[0]:vector<int>{-1};for(int j:fixed){if(j>=0){a[0]=prof[j];if(a[0].m4!=c*g(0)%17)continue;}anchors++;bool ok=1;
   for(int u:unused){V6 m6{};V8 m8{};for(int j=0;j<=d6;j++)for(int k=0;k<7;k++)m6[k]=(m6[k]+w6[u][j]*a[base6[j]].m6[k])%17;for(int j=0;j<=d8;j++)for(int k=0;k<9;k++)m8[k]=(m8[k]+w8[u][j]*a[base8[j]].m8[k])%17;
    if(find(orbit.begin(),orbit.end(),u)!=orbit.end()||(f==4&&u==0)){if(a[u].m6!=m6||a[u].m8!=m8||a[u].m4!=c*g(u)%17){ok=0;break;}}
    else if(find(reps.begin(),reps.end(),u)!=reps.end()){if(!look[u][c].count({enc(m6),enc(m8)})){ok=0;break;}}
   }if(ok){passes++;cout<<"SURVIVE "<<f<<" "<<r<<" "<<s<<" "<<b<<" "<<i<<" "<<j<<"\n";}
  }
 }cerr<<"RESULT "<<f<<" "<<r<<" "<<s<<" "<<b<<" profiles="<<prof.size()<<" anchors="<<anchors<<" passes="<<passes<<"\n";
}
int main(int argc,char**argv){for(f=4;f<=5;f++)for(int rr:{4,13})for(int ss:{4,13})for(int bb:{2,8}){r=rr;s=ss;b=bb;if(argc>1&&f!=atoi(argv[1]))continue;if(argc>2&&r!=atoi(argv[2]))continue;if(argc>3&&s!=atoi(argv[3]))continue;if(argc>4&&b!=atoi(argv[4]))continue;solve();}}
