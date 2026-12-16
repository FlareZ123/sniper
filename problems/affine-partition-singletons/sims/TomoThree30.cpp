#include <bits/stdc++.h>
using namespace std;
constexpr int q=17, n=18, r=7;
int mod(int x){ x%=q; return x<0?x+q:x; }
int inv(int x){for(int y=1;y<q;y++)if(mod(x*y)==1)return y;abort();}
int X(int i){return i==17?0:1;} int Y(int i){return i==17?1:i;}
int norm(int x,int y){x=mod(x);y=mod(y);return x?mod(y*inv(x)):17;}
int val(int w,int p){return mod(X(w)*(p/17)+Y(w)*(p%17));}
struct Mat{int a,b,c,d;array<int,18> perm;};
vector<Mat> group(){vector<Mat> g;for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(mod(a*d-b*c)&&(a?a:b?b:c?c:d)==1){Mat m{a,b,c,d,{}};for(int i=0;i<n;i++)m.perm[i]=norm(a*X(i)+b*Y(i),c*X(i)+d*Y(i));g.push_back(m);}assert(g.size()==4896);return g;}
int Q(int ty,int x,int y){return mod(ty==0?x*y:ty==1?y*y:x*x-3*y*y);}
using Cub=array<int,4>; // x^3, x^2 y, x y^2, y^3
Cub mul(Cub p,int a,int b){Cub v{};for(int i=0;i<4;i++){v[i]=mod(v[i]+a*p[i]);if(i+1<4)v[i+1]=mod(v[i+1]+b*p[i]);}return v;}
Cub hpoly(int ty,int a,int b){if(ty==0)return {a,0,0,b};if(ty==1)return {a,b,0,0};return {0,0,a,b};}
Cub transform(Cub h,Mat m){Cub z{};for(int i=0;i<4;i++)if(h[i]){Cub p{h[i],0,0,0};for(int j=0;j<3-i;j++)p=mul(p,m.a,m.b);for(int j=0;j<i;j++)p=mul(p,m.c,m.d);for(int j=0;j<4;j++)z[j]=mod(z[j]+p[j]);}return z;}
int remclass(int ty,Cub p){int a,b;if(ty==0){a=p[0];b=p[3];}else if(ty==1){a=p[0];b=p[1];}else{a=mod(p[2]+3*p[0]);b=mod(p[3]+3*p[1]);}assert(a||b);return norm(a,b);}
int heval(Cub h,int x,int y){return mod(h[0]*x*x*x+h[1]*x*x*y+h[2]*x*y*y+h[3]*y*y*y);}
vector<Mat> qstab(int ty,const vector<Mat>&g){vector<Mat> z;int i=0;while(!Q(ty,X(i),Y(i)))i++;for(auto&m:g){int c=mod(Q(ty,m.a*X(i)+m.b*Y(i),m.c*X(i)+m.d*Y(i))*inv(Q(ty,X(i),Y(i))));if(!c)continue;bool ok=1;for(int w=0;w<n;w++)if(Q(ty,m.a*X(w)+m.b*Y(w),m.c*X(w)+m.d*Y(w))!=mod(c*Q(ty,X(w),Y(w)))){ok=0;break;}if(ok)z.push_back(m);}return z;}
struct Cover{array<int,3> p;array<int,7> res;};
int paircode(int a,int b){if(a>b)swap(a,b);return a*17+b;}
uint64_t ctarr=0,ctcover=0,ctp=0,ctsurv=0,ctvalid=0;int maxrows=0,maxcovers=0;array<uint64_t,19> rowhist{};
using Bits=array<uint64_t,2>;
Bits band(Bits a,Bits b){return {a[0]&b[0],a[1]&b[1]};}Bits bor(Bits a,Bits b){return {a[0]|b[0],a[1]|b[1]};}bool nonempty(Bits a){return a[0]||a[1];}
Bits opt[7][2];
vector<Cover> covers(const array<int,7>&w,const array<int,7>&l){array<int,289> pm{};vector<int> high;for(int p=0;p<289;p++){for(int k=0;k<7;k++)if(val(w[k],p)==l[k])pm[p]|=1<<k;int d=__builtin_popcount((unsigned)pm[p]);assert(d<=3);if(d>=2)high.push_back(p);}unordered_set<int> seen;vector<Cover> out;for(int i=0;i<(int)high.size();i++)for(int j=i+1;j<(int)high.size();j++){int p=high[i],z=high[j],rem=127^(pm[p]|pm[z]);assert(rem);int d=__builtin_popcount((unsigned)rem);auto add=[&](int t){if(t==p||t==z||(pm[t]&rem)!=rem)return;array<int,3>a={p,z,t};sort(a.begin(),a.end());int key=(a[0]*289+a[1])*289+a[2];if(!seen.insert(key).second)return;Cover c{a,{}};for(int k=0;k<7;k++){array<int,3> vals{val(w[k],a[0]),val(w[k],a[1]),val(w[k],a[2])};auto it=find(vals.begin(),vals.end(),l[k]);assert(it!=vals.end());swap(*it,vals[2]);c.res[k]=paircode(vals[0],vals[1]);}out.push_back(c);};if(d>=2){for(int t:high)if((pm[t]&rem)==rem){add(t);break;}}else{for(int t=0;t<289;t++)if(pm[t]&rem)add(t);}}
 sort(out.begin(),out.end(),[](auto&a,auto&b){return a.p<b.p;});return out;}
void process(int ty,int hc,int mask,const array<int,7>&w,const array<int,7>&l,bool countonly){ctarr++;auto cv=covers(w,l);int C=cv.size();ctcover+=C;maxcovers=max(maxcovers,C);if(C==0||countonly)return;ctvalid++;unordered_map<int,vector<int>> idx;for(int i=0;i<C;i++)idx[cv[i].res[0]*289+cv[i].res[1]].push_back(i);
 for(int i=0;i<C;i++)for(int j=i;j<C;j++){ctp++;int seq[7][2][17]{};bool ok[7][2]{};Bits allowed{~0ull,~0ull};bool bad=0;for(int k=0;k<7;k++){int a=cv[i].res[k]/17,b=cv[i].res[k]%17,c=cv[j].res[k]/17,d=cv[j].res[k]%17;Bits local{};for(int o=0;o<2;o++){int e=o?d:c,f=o?c:d;if(a==e||b==f)continue;ok[k][o]=1;local=bor(local,opt[k][o]);for(int t=0;t<17;t++)seq[k][o][t]=paircode(mod(a+(e-a)*t),mod(b+(f-b)*t));}allowed=band(allowed,local);if(!nonempty(allowed)){bad=1;break;}}if(bad)continue;
 int count[128]{};Bits alive=allowed;int best=0;array<Bits,17> possible{};possible[0]=possible[1]=allowed;
 for(int t=2;t<17&&nonempty(alive);t++){Bits can{};for(int o0=0;o0<2;o0++)if(ok[0][o0])for(int o1=0;o1<2;o1++)if(ok[1][o1]){Bits base=band(alive,band(opt[0][o0],opt[1][o1]));if(!nonempty(base))continue;int key=seq[0][o0][t]*289+seq[1][o1][t];auto it=idx.find(key);if(it==idx.end())continue;for(int c:it->second){Bits good=base;for(int k=2;k<7&&nonempty(good);k++){Bits local{};for(int o=0;o<2;o++)if(ok[k][o]&&seq[k][o][t]==cv[c].res[k])local=bor(local,opt[k][o]);good=band(good,local);}can=bor(can,good);}}
 possible[t]=can;for(int k=0;k<2;k++){uint64_t z=can[k];while(z){int b=__builtin_ctzll(z);z&=z-1;int &c=count[64*k+b];c++;best=max(best,c);}}
 // No pruning: all seventeen parameter values are tested for every compatible choice.
 }
 maxrows=max(maxrows,best+2);rowhist[best+2]++;if(best<5)continue;
 for(int m=0;m<128;m++)if(count[m]>=5){ctsurv++;if(ctsurv<=50){cout<<"SURV ty "<<ty<<" hc "<<hc<<" mask "<<mask<<" pair "<<i<<","<<j<<" choice "<<m<<" rows "<<count[m]+2<<" p0 ";for(int x:cv[i].p)cout<<x<<",";cout<<" p1 ";for(int x:cv[j].p)cout<<x<<",";cout<<" t ";for(int t=0;t<17;t++)if((possible[t][m/64]>>(m%64))&1)cout<<t<<",";cout<<"\n";}} }
}
int main(int argc,char**argv){int typ=argc>1?atoi(argv[1]):-1,shard=argc>2?atoi(argv[2]):0,shards=argc>3?atoi(argv[3]):1;bool countonly=argc>4;assert(shard>=0&&shard<shards);for(int k=0;k<7;k++)for(int m=0;m<128;m++)opt[k][(m>>k)&1][m/64]|=1ull<<(m%64);auto g=group();for(int ty=0;ty<3;ty++)if(typ<0||ty==typ){auto qs=qstab(ty,g);vector<int> hcs;for(int hc=0;hc<18;hc++)if((ty==0&&hc>0&&hc<17)||(ty==1&&hc<17)||ty==2)hcs.push_back(hc);array<bool,18> seen{};for(int hc:hcs)if(!seen[hc]){Cub h=hpoly(ty,X(hc),Y(hc));vector<Mat> stab;for(auto&m:qs){int c=remclass(ty,transform(h,m));seen[c]=1;if(c==hc)stab.push_back(m);}int bad=0;for(int w=0;w<18;w++)if(!Q(ty,X(w),Y(w)))bad|=1<<w;uint64_t reps=0;for(int mask=0;mask<(1<<18);mask++){if(mask&bad||__builtin_popcount((unsigned)mask)!=7)continue;bool first=1;for(auto&m:stab){int v=0;for(int w=0;w<18;w++)if(mask>>w&1)v|=1<<m.perm[w];if(v<mask){first=0;break;}}if(!first)continue;reps++;if((reps-1)%shards!=shard)continue;array<int,7>w{},l{};int k=0;for(int d=0;d<18;d++)if(mask>>d&1){w[k]=d;l[k]=mod(heval(h,X(d),Y(d))*inv(Q(ty,X(d),Y(d))));k++;}process(ty,hc,mask,w,l,countonly);}cerr<<"TYPE "<<ty<<" H "<<hc<<" qstab "<<qs.size()<<" stab "<<stab.size()<<" reps "<<reps<<" shard "<<shard<<"/"<<shards<<"\n";}}
 cout<<"TOTAL arr "<<ctarr<<" valid "<<ctvalid<<" covers "<<ctcover<<" maxcovers "<<maxcovers<<" pairs "<<ctp<<" maxrows "<<maxrows<<" survivors "<<ctsurv<<"\n";for(int i=0;i<19;i++)if(rowhist[i])cout<<"HIST "<<i<<" "<<rowhist[i]<<"\n";}
