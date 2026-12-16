#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <string>
using namespace std;
using U=uint64_t; using V=array<int,4>;
struct Group{V v;int p;U s;};
struct Check{
 int n,mode,N; // mode 0: degree two; 1: disjoint cut pairs; 2: matching geometry
 vector<V> elt; int idx[256],perm[64][64],units[4],pairhi[3],pairids[6][2];
 vector<pair<int,int>> edges,seed; vector<Group> groups,ext; int mult[6][2]{};
 long long nodes=0,evenext=0,terminal=0,bad=0,interior=0,low=0,high=0;
 int maxmass=0,maxgroups=0;
 int mass(V v){int a=0;for(int i=0;i<n;i++)a+=v[i];return a;}
 int code(V a){int r=0;for(int i=0;i<n;i++)r=4*r+a[i];return r;}
 int id(V a){for(int i=0;i<n;i++)a[i]=(a[i]+8)%4;if(mode==1){for(int j:{0,2})if(a[j]>=2){a[j]=(a[j]+2)%4;a[j+1]=(a[j+1]+2)%4;}}else if(a[0]>=2)for(int i=0;i<n;i++)a[i]=(a[i]+2)%4;int r=idx[code(a)];assert(r>=0);return r;}
 U tr(U s,int g){U t=0;while(s){int i=__builtin_ctzll(s);s&=s-1;t|=U(1)<<perm[g][i];}return t;}
 bool prune(U s){if(mode==1)return tr(s,units[0])==s||tr(s,units[2])==s||tr(s,pairhi[1])==s;for(int i=0;i<n;i++)if(tr(s,units[i])==s)return true;int p=0;if(n==4)for(int i:pairhi)p+=tr(s,i)==s;return p>=2;}
 U sumset(U a,U b){U s=0;while(b){int g=__builtin_ctzll(b);b&=b-1;s|=tr(a,g);}return s;}
 int ei(int a,int b){if(a>b)swap(a,b);for(int k=0;k<(int)edges.size();k++)if(edges[k]==pair<int,int>{a,b})return k;assert(false);return -1;}
 int pairtotal(int a,int b){int k=ei(a,b);return mult[k][0]+mult[k][1];}
 bool exactly(vector<pair<int,int>> want){for(int k=0;k<(int)edges.size();k++){int c=count(want.begin(),want.end(),edges[k]);if(mult[k][0]!=c||mult[k][1])return false;}return true;}
 int cut(int mask,const vector<int>& mains,bool& dom){int c=0;dom=false;auto in=[&](int i){return (mask>>i)&1;};for(auto [i,j]:seed)c+=in(i)^in(j);for(int k=0;k<(int)edges.size();k++){auto[i,j]=edges[k];if(in(i)!=in(j))c+=mult[k][0]+mult[k][1];}for(int k=0;k<(int)ext.size();k++){int a=0,m=mass(ext[k].v);for(int i=0;i<n;i++)if(in(i))a+=ext[k].v[i];bool fixed=find(mains.begin(),mains.end(),k)!=mains.end();c+=fixed?a:min(a,m-a);if(!fixed&&a>0&&a>=m-a)dom=true;}return c;}
 bool restricted(const vector<int>& mains,int allowed){for(int mask=1;mask<(1<<n);mask++)if((mask&allowed)==mask){bool dom=false;int c=cut(mask,mains,dom),req=__builtin_popcount(mask)>=2?4:3;if(c<req||(c==3&&dom))return false;}return true;}
 void inspect(){terminal++;int d[4]{},e[4]{},a[4]{};for(auto[i,j]:seed){d[i]++;d[j]++;a[i]++;a[j]++;}for(auto g:ext)for(int i=0;i<n;i++){d[i]+=g.v[i];e[i]+=g.v[i];if(mode!=2||i>0)a[i]+=g.v[i];}for(int k=0;k<(int)edges.size();k++){auto[i,j]=edges[k];d[i]+=mult[k][0]+mult[k][1];d[j]+=mult[k][0]+mult[k][1];bool extra=mode==1?(i^j)==2:i>0;if(extra&&mult[k][0]){a[i]++;a[j]++;}}
 for(int i=0;i<n;i++)if(d[i]<3||d[i]%2==0||a[i]<(mode==0?2:3))return;
 for(int mask=1;mask<(1<<n)-1;mask++){bool dom=false;int c=cut(mask,{},dom);if(c<3||(mode==1&&(mask==5||mask==10)&&c>3))return;}
 if(mode==0){bad++;assert(ext.size()==1&&(ext[0].v==V{1,1,1,0}));assert(d[0]==3&&d[1]==3&&d[2]==3);for(int k=0;k<3;k++)assert(mult[k][0]==0&&mult[k][1]==(k==2));return;}
 if(mode==1){bad++;return;}
 assert(d[0]==3);
 if(*max_element(d+1,d+4)>=5)for(int main=0;main<(int)ext.size();main++)if(mass(ext[main].v)>=4&&restricted({main},15)){
    interior++;V v=ext[main].v;int h=-1;for(int i=1;i<4;i++)if(v[i]==2)h=i;assert(h>0&&v[0]==0&&ext[main].p==1);vector<int> oth;for(int i=1;i<4;i++)if(i!=h){oth.push_back(i);assert(v[i]==1&&d[i]==3);}assert(d[h]==5);
    bool shared=ext.size()==2&&ext[1-main].v==v&&ext[1-main].p==1&&exactly({});bool diamond=ext.size()==1&&exactly({{min(h,oth[0]),max(h,oth[0])},{min(h,oth[1]),max(h,oth[1])}});assert(shared||diamond);
 }
 if(pairtotal(1,2)||pairtotal(1,3))return;
 if(d[1]==3)for(int main=0;main<(int)ext.size();main++)if(mass(ext[main].v)>=4&&ext[main].v[1]==2){bool ok=true;for(int k=0;k<(int)ext.size();k++)if(k!=main&&(ext[k].v[1]||ext[k].v[2]+ext[k].v[3]<4))ok=false;if(ok&&restricted({main},13)){low++;assert(ext.size()==1&&(ext[main].v==V{0,2,2,2})&&ext[main].p==1&&exactly({})&&d[2]==3&&d[3]==3);}}
 if(d[1]==5){vector<int> mains;bool ok=true;for(int k=0;k<(int)ext.size();k++){auto v=ext[k].v;if(v[1]==2&&v[2]+v[3]>=2)mains.push_back(k);else if(v[1]||v[2]+v[3]<4)ok=false;}if(ok&&mains.size()==2&&restricted(mains,13)){high++;assert(ext.size()==2&&ext[0].p==1&&ext[1].p==1&&exactly({})&&d[2]==3&&d[3]==3);V v=ext[0].v,w=ext[1].v;assert((v==V{0,2,1,1}&&w==v)||(v==V{0,2,0,2}&&w==V{0,2,2,0}));}}
 }
 void ep(U s,int k){if(k==2*(int)edges.size()){inspect();return;}int e=k/2,p=k%2;U cur=s;for(int m=0;m<=(mode==0?2:5);m++){mult[e][p]=m;ep(cur,k+1);cur|=tr(cur,pairids[e][p]);if(prune(cur))break;}mult[e][p]=0;}
 void ee(U s,int start,int M){nodes++;maxmass=max(maxmass,M);maxgroups=max(maxgroups,(int)ext.size());if(M>0&&M%2==n%2){evenext++;ep(s,mode==2?6:0);}for(int i=start;i<(int)groups.size();i++){U t=sumset(s,groups[i].s);if(prune(t))continue;assert(__builtin_popcountll(t)>__builtin_popcountll(s));ext.push_back(groups[i]);ee(t,i,M+mass(groups[i].v));ext.pop_back();}}
 Check(int m):n(m==0?3:4),mode(m){fill(begin(idx),end(idx),-1);for(int a=0;a<2;a++)for(int b=0;b<4;b++)for(int c=0;c<(mode==1?2:4);c++)for(int d=0;d<(n==3?1:4);d++){V v{a,b,c,d};if(mass(v)%2==0){idx[code(v)]=elt.size();elt.push_back(v);}}N=elt.size();assert(N==(mode==0?16:mode==1?32:64));for(int i=0;i<N;i++)for(int j=0;j<N;j++){V v=elt[i];for(int k=0;k<n;k++)v[k]+=elt[j][k];perm[i][j]=id(v);}for(int i=0;i<n;i++){V v{};v[i]=2;units[i]=id(v);}if(n==4)for(int i=1;i<4;i++){V v{2,0,0,0};v[i]=2;pairhi[i-1]=id(v);}for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int k=edges.size();edges.push_back({i,j});V v{};v[i]=v[j]=1;pairids[k][0]=id(v);v[j]=3;pairids[k][1]=id(v);}seed=mode==0?vector<pair<int,int>>{{0,1},{0,2}}:mode==1?vector<pair<int,int>>{{0,1},{2,3}}:vector<pair<int,int>>{{0,1},{0,2},{0,3}};
 for(int a=0;a<=2;a++)for(int b=0;b<=2;b++)for(int c=0;c<=2;c++)for(int d=0;d<=(n==3?0:2);d++){V v{a,b,c,d};if(mass(v)<3||(mode==2&&(a!=0||(mass(v)==3&&v!=V{0,1,1,1}))))continue;for(int p=0;p<2;p++){U s=0;for(int i=0;i<=a;i++)for(int j=0;j<=b;j++)for(int k=0;k<=c;k++)for(int l=0;l<=d;l++)if((i+j+k+l)%2==p)s|=U(1)<<id(V{i-p,j,k,l});groups.push_back({v,p,s});}}
 U s=1;for(auto[i,j]:seed)s|=tr(s,pairids[ei(i,j)][0]);ee(s,0,0);cout<<"mode="<<mode<<" groups="<<groups.size()<<" nodes="<<nodes<<" evenext="<<evenext<<" terminal="<<terminal<<" bad="<<bad<<" interior="<<interior<<" low="<<low<<" high="<<high<<"\n";
 if(mode==0)assert(bad==2&&terminal==138);if(mode==1)assert(bad==0&&terminal==42444);if(mode==2)assert(interior==9&&low==1&&high==2&&terminal==453);
 }
};
void cycle4(){vector<pair<int,int>> es{{0,1},{1,2},{2,3},{0,3}};int n=0;for(int p=0;p<16;p++)if(__builtin_parity(p))for(int g0=0;g0<16;g0++)for(int g1=0;g1<16;g1++){bool ok=false;for(int x=0;x<16;x++){int d[4]{},lo=0,hi=0;for(int k=0;k<4;k++)if((x>>k)&1){d[es[k].first]++;d[es[k].second]++;}for(int i=0;i<4;i++){lo|=(d[i]&1)<<i;hi|=((d[i]>>1)&1)<<i;}int f=lo^p,q=hi^(g0&~f)^(g1&f);bool safe=true;for(auto[i,j]:es)if(((f>>i)^(f>>j))&((q>>i)^(q>>j))&1)safe=false;if(safe){ok=true;break;}}assert(ok);n++;}cout<<"C4 types="<<n<<"\n";}
int main(){for(int m=0;m<3;m++)Check c(m);cycle4();}
