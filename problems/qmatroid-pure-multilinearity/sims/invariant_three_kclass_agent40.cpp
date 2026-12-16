// Exact marked bottom-row-code classification for a=4,n2=1,delta=0.
// Usage: kclass KIND OUTPUT, KIND=0 all singular ranks 3, 1 rank 2 outside
// the marked singular 3-space, 2 rank 2 inside. No NDEBUG.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <unordered_set>
#include <unordered_map>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <cassert>
#include <iostream>
using namespace std;
using u16=uint16_t;
int v[65536][16],tv[65536][16],rk[65536],km[65536],lm[65536];
vector<int> gl4,gl3,gl2;
struct LR{int l,r;};
vector<LR> stab;
int mul(int a,int b){int m=0;for(int j=0;j<4;j++)m|=v[a][(b>>(4*j))&15]<<(4*j);return m;}
int act(LR g,int a){return mul(g.l,mul(a,g.r));}
int transpose(int a){int b=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)b|=1<<(4*j+i);return b;}
vector<int> span(const vector<int>&b){vector<int>s={0};for(int a:b){int n=s.size();for(int j=0;j<n;j++)s.push_back(s[j]^a);}sort(s.begin(),s.end());return s;}
bool valid(const vector<int>&s,int rankmin,int rankmax,int &ks,int &ls){ks=ls=0;for(int a:s){if(!a)continue;if(rk[a]<rankmin||rk[a]>rankmax)return false;if(rk[a]<4){if((ks&km[a])||(ls&lm[a]))return false;ks|=km[a];ls|=lm[a];}}return true;}
int red(int a,const vector<int>&s){int best=a;for(int b:s)best=min(best,a^b);return best;}
vector<int> sortedspan(int a,int b,int c){return span({a,b,c});}
int inv(int a){int r=0;for(int j=0;j<4;j++){for(int x=1;x<16;x++)if(v[a][x]==1<<j){r|=x<<(4*j);break;}}assert(rk[r]==4);return r;}
LR norm(int a){int rb=0,lb=0,si=1,c=0;for(int p=1;p<16&&c<3;p++){int x=v[a][p];if(si>>x&1)continue;rb|=p<<(4*c);lb|=x<<(4*c);int mask=si;for(int z=0;z<16;z++)if(mask>>z&1)si|=1<<(z^x);c++;}assert(c==3);int p=__builtin_ctz(km[a]),y=1;while(si>>y&1)y++;rb|=p<<12;lb|=y<<12;LR g={inv(lb),rb};assert(act(g,a)==1057);return g;}
vector<LR> fullstab(const vector<int>&s,vector<int>*canon){vector<LR> out;vector<int> best=s;if(rk[s[1]]==2 || any_of(s.begin(),s.end(),[](int a){return rk[a]==2;})){for(auto g:stab){vector<int> z;for(int x:s)z.push_back(act(g,x));sort(z.begin(),z.end());if(z<best)best=z;if(z==s)out.push_back(g);}if(canon)*canon=best;return out;}for(int a:s)if(a){auto g=norm(a);vector<int> t;for(int x:s)t.push_back(act(g,x));for(auto h:stab){vector<int> z;for(int x:t)z.push_back(act(h,x));sort(z.begin(),z.end());if(z<best)best=z;if(z==s)out.push_back({mul(h.l,g.l),mul(g.r,h.r)});}}if(canon)*canon=best;return out;}
int main(int argc,char**argv){assert(argc==3);int kind=atoi(argv[1]);assert(0<=kind&&kind<=2);int mode=kind==2;for(int a=0;a<65536;a++){for(int p=1;p<16;p++){int j=__builtin_ctz(p);v[a][p]=v[a][p^(1<<j)]^((a>>(4*j))&15);}int mask=0;for(int p=0;p<16;p++){mask|=1<<v[a][p];if(p&&!v[a][p])km[a]|=1<<p;}rk[a]=__builtin_ctz(__builtin_popcount(mask));if(rk[a]==4)gl4.push_back(a);if((a&0xffcc)==0&&rk[a]==2)gl2.push_back(a);if((a&0xf888)==0&&(a>>12)==0&&rk[a]==3)gl3.push_back(a);for(int l=1;l<16;l++)for(int j=0;j<4;j++)tv[a][l]|=__builtin_parity(l&v[a][1<<j])<<j;for(int l=1;l<16;l++)if(!tv[a][l])lm[a]|=1<<l;}
 assert(gl4.size()==20160&&gl3.size()==168);int e=mode?33:1057;assert(rk[e]==(mode?2:3));assert(gl2.size()==6);
 if(mode){
 for(int a:gl2){int ai=0;for(int b:gl2)if(mul(a,b)==e){ai=b;break;}assert(ai);for(int d:gl2)for(int ee:gl2)for(int b=0;b<16;b++)for(int c=0;c<16;c++){
 int L=a|((d&3)<<10)|((d&48)<<10)|((b&3)<<8)|((b&12)<<10),R=ai|((ee&3)<<10)|((ee&48)<<10)|((c&3)<<2)|((c&12)<<4);assert(rk[L]==4&&rk[R]==4&&act({L,R},e)==e);stab.push_back({L,R});}}
 }else for(int a:gl3){int ai=0;for(int b:gl3)if(mul(a,b)==e){ai=b;break;}assert(ai);for(int l=0;l<8;l++)for(int r=0;r<8;r++){int L=a|((l|8)<<12),R=ai|8<<12;for(int j=0;j<3;j++)if(r>>j&1)R|=8<<(4*j);assert(mul(L,mul(e,R))==e);stab.push_back({L,R});}}
 assert(stab.size()==(mode?55296:10752));
 vector<int> pc;vector<bool> pv(65536);int ks,ls;
 for(int b=1;b<65536;b++)if(b<(b^e)&&(rk[b]==3&&rk[b^e]==3&&valid({e,b,b^e},mode?2:3,3,ks,ls))){pc.push_back(b);pv[b]=true;}
 printf("pair candidates %zu\n",pc.size());fflush(stdout);
 vector<pair<int,vector<LR>>> pairs;
 for(int b:pc)if(pv[b]){vector<LR> st;int orb=0;for(auto g:stab){int x=act(g,b);int z=min(x,x^e);if(pv[z]){pv[z]=false;orb++;}if(z==b)st.push_back(g);}assert(orb*st.size()==stab.size());pairs.push_back({b,st});printf("pair %d orbit %d stab %zu\n",b,orb,st.size());}
 printf("pairs %zu\n",pairs.size());fflush(stdout);
 vector<array<int,3>> triples;
 for(auto &[b,st]:pairs){auto s=span({e,b});vector<int> tc;vector<bool> used(65536);for(int c=1;c<65536;c++){if(red(c,s)!=c)continue;auto t=span({e,b,c});if(t.size()!=8||(!valid(t,mode?2:3,3,ks,ls)||count_if(t.begin(),t.end(),[](int a){return rk[a]==2;})!=mode))continue;tc.push_back(c);used[c]=true;}
 int n=0;for(int c:tc)if(used[c]){int orb=0,stn=0;for(auto g:st){int z=red(act(g,c),s);if(used[z]){used[z]=false;orb++;}if(z==c)stn++;}assert(orb*stn==(int)st.size());triples.push_back({e,b,c});n++;}
 printf("pair %d triple candidates %zu orbits %d\n",b,tc.size(),n);fflush(stdout);}
 printf("marked triple reps %zu\n",triples.size());fflush(stdout);
 map<vector<int>,int> uniq;vector<array<int,3>> canontr;for(auto b:triples){auto sp=span({b[0],b[1],b[2]});vector<int> c;fullstab(sp,&c);uniq[c]++;}
 printf("UNMARKED S classes %zu\n",uniq.size());for(auto &[sp,n]:uniq){vector<int> b;vector<int> u={0};for(int a:sp)if(find(u.begin(),u.end(),a)==u.end()){b.push_back(a);u=span(b);}assert(b.size()==3);canontr.push_back({b[0],b[1],b[2]});printf("S %d %d %d flags %d stab %zu\n",b[0],b[1],b[2],n,fullstab(sp,nullptr).size());}triples=canontr;fflush(stdout);
 // Classify all 5-dimensional extensions containing the marked singular 3-space.
 long long totalcos=0,totalpairs=0,totalsplit=0,totalorbits=0;map<int,long long> hist;
 FILE *out=fopen(argv[2],"w");assert(out);
 for(int id=0;id<(int)triples.size();id++){auto b=triples[id];auto s=span({b[0],b[1],b[2]});int sk,sl;assert(valid(s,mode?2:3,3,sk,sl));struct Cos{int a,ks,ls,n,n2;vector<int> sing;};vector<Cos> cs;vector<int> ix(65536,-1);for(int a=1;a<65536;a++){if(red(a,s)!=a)continue;vector<int> w;for(int x:s)w.push_back(a^x);int k,l;if(!valid(w,kind==1?2:3,4,k,l)||(k&sk)||(l&sl))continue;vector<int>sing;int n2=0;for(int x:w)if(rk[x]<4){sing.push_back(x);n2+=rk[x]==2;}if(kind==0?(sing.size()<2||sing.size()>4):(sing.size()!=2||n2>1-mode))continue;int n=__builtin_popcount((unsigned)k);ix[a]=cs.size();cs.push_back({a,k,l,n,n2,sing});}
 totalcos+=cs.size();long long count=0,spl=0;set<array<int,3>> leaves;for(int i=0;i<(int)cs.size();i++)for(int j=i+1;j<(int)cs.size();j++){auto &a=cs[i],&d=cs[j];if((a.ks&d.ks)||(a.ls&d.ls))continue;int q=red(a.a^d.a,s),l=ix[q];if(l<=j)continue;auto &c=cs[l];if(a.n+d.n+c.n!=(mode?6:8)||a.n2+d.n2+c.n2!=(kind==1?1:0)||(c.ks&(a.ks|d.ks))||(c.ls&(a.ls|d.ls)))continue;count++;
 bool good=false;for(int x:a.sing)for(int y:d.sing){if(find(c.sing.begin(),c.sing.end(),x^y)==c.sing.end())continue;for(int z:a.sing)if(z!=x)for(int t:d.sing)if(t!=y&&((x^z)!=(y^t))&&find(c.sing.begin(),c.sing.end(),z^t)!=c.sing.end())good=true;}
 if(good){spl++;leaves.insert({a.a,d.a,c.a});} }
 auto st=fullstab(s,nullptr);long long orbct=0,coverage=0;while(!leaves.empty()){auto z=*leaves.begin();set<array<int,3>> orb;for(auto g:st){array<int,3> t;for(int i=0;i<3;i++)t[i]=red(act(g,z[i]),s);sort(t.begin(),t.end());orb.insert(t);}for(auto t:orb){assert(leaves.erase(t)==1);}coverage+=orb.size();orbct++;fprintf(out,"%d %d %d %d %d\n",b[0],b[1],b[2],z[0],z[1]);}assert(coverage==spl);printf("EXTENSION ORBITS %lld\n",orbct);
 totalpairs+=count;totalsplit+=spl;totalorbits+=orbct;hist[cs.size()]++;
 if(count||id%100==99)printf("triple %d [%d %d %d] cosets %zu ext %lld split %lld\n",id,b[0],b[1],b[2],cs.size(),count,spl);fflush(stdout);
 }
 fclose(out);printf("total cosets %lld extension %lld split %lld orbits %lld hist",totalcos,totalpairs,totalsplit,totalorbits);assert(totalorbits==(kind==0?3492:kind==1?20:9));for(auto [k,v]:hist)printf(" %d:%lld",k,v);puts("");
}
