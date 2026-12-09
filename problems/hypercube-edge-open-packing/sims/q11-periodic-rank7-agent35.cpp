#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
inline int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
inline int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
inline U bit(int i){return (U)1<<i;}
struct Prof{array<int,12> h{},cum{};int u,D,j;};
struct Search{
 int n=128,Nbad=15,target=113,M=11,jmax;U all=~(U)0;U one[128]{},many[128]{},cov[128]{},inv[128]{}, mult[128][12]{};vector<pair<int,int>>off;U offmask=0;uint64_t nodes=0;uint64_t limit=0;bool abort=false;vector<int>witness;vector<Prof>profs;uint64_t roots=0;int repeatpar=0,singles=0;
 Search(const vector<int>&B){map<int,int>f;for(int b:B)f[b]++;for(auto [b,c]:f){off.push_back({b,c});offmask|=bit(b);repeatpar^=(c*(c-1)/2)%2;singles+=(c==1);}for(int c=0;c<n;c++){for(auto [b,v]:off){int y=c^b;cov[c]|=bit(y);inv[y]|=bit(c);mult[c][v]|=bit(y);if(v==1)one[c]|=bit(y);else many[c]|=bit(y);}}}
 void genprof(int m){profs.clear();M=m;for(int u:{113,114}){if(u>singles*m)continue;int D=128-u,C=11*m-u;if(m>D||C<0)continue;Prof p;p.u=u;p.D=D;p.h[1]=u;auto rec=[&](auto&&rec,int j,int c,int d)->void{if(j==12){if(c)return;p.h[0]=D-d;int a=0,pp=0,par=0;for(int k=2;k<12;k++){if(k%2){a+=p.h[k];pp+=(k-1)/2*p.h[k];}par^=(k*(k-1)/2*p.h[k])%2;}int z=D-a,q=pp+5*(z-m);if((m-z)%2||q<0||18*pp>10*(10*D-128)||9*D+m+a-2*pp<128||par!=(m*repeatpar)%2||(a==0&&pp==0&&q==0))return;if(many[0]&&d<m)return;int v=0;p.j=0;for(int k=11;k>=0;k--){v+=p.h[k];p.cum[k]=v;if(p.h[k]&&!p.j)p.j=k;}profs.push_back(p);return;}for(int k=0;k<=min(c/j,D-d);k++){p.h[j]=k;rec(rec,j+1,c-j*k,d+k);}p.h[j]=0;};rec(rec,2,C,0);}}
 // Add candidate to exact at-least multiplicity masks. Iterate levels downward.
 bool add(U carray[12],int c){for(int w=1;w<=11;w++){U mask=mult[c][w];if(!mask)continue;if(w>jmax||carray[jmax-w+1]&mask)return false;for(int j=jmax;j>=1;j--){if(j<=w)carray[j]|=mask;else carray[j]|=carray[j-w]&mask;}}return true;}
 bool dfs(U avail,const U at[12],U holes,U sel,int m,const vector<int>&pids){
  nodes++;if(limit&&nodes>limit){abort=true;return false;}
  U once=at[1]&~at[2],multi=at[2],covered=at[1];int u=pc(once),loss=11*m-u,remain=M-m,lossmax=11*M-target;
  if(u>=target){for(U a=sel;a;a&=a-1)witness.push_back(first(a));return true;}
  if(remain<=0||loss>lossmax||u+11*remain<target||pc(multi|holes)>Nbad)return false;
  U uncovered=all&~(covered|holes);if(!uncovered)return false;
  int cnt[12]{};for(int j=1;j<=jmax;j++)cnt[j]=pc(at[j]);vector<int>ids;ids.reserve(pids.size());int maxcum[12]{};int maxholes=0,maxloss=0;for(int i:pids){auto&p=profs[i];if(pc(holes)>p.h[0]||pc(multi|holes)>p.D||loss>11*M-p.u)continue;bool ok=true;for(int j=1;j<=jmax;j++)if(cnt[j]>p.cum[j]){ok=false;break;}if(!ok)continue;ids.push_back(i);for(int j=1;j<=jmax;j++)maxcum[j]=max(maxcum[j],p.cum[j]);maxholes=max(maxholes,p.h[0]);maxloss=max(maxloss,11*M-p.u);}if(ids.empty())return false;
  U possible=0,unions=0;int costcnt[12]={};
  for(U aa=avail;aa;aa&=aa-1){int c=first(aa);int delta=pc(one[c]&~covered)-pc(once&cov[c]);int loss2=loss+11-delta;
   if(loss2>maxloss||pc(multi|holes|many[c]|(once&cov[c]))>Nbad)continue;
   // Exact maximum multiplicity, and any level whose final upper bound is already reached.
   bool ok=true;for(int w=1;w<=11&&ok;w++){U mask=mult[c][w];if(!mask)continue;if(w>jmax||at[jmax-w+1]&mask){ok=false;break;}for(int j=1;j<=jmax;j++){U newbits=mask&(j<=w?all:at[j-w])&~at[j];if(cnt[j]+pc(newbits)>maxcum[j]){ok=false;break;}}}
   if(!ok)continue;
   possible|=bit(c);unions|=cov[c];costcnt[11-pc(one[c]&~covered)]++;
  }
  avail=possible;if(pc(avail)<remain)return false;
  int lb=loss,k=remain;for(int i=0;i<12&&k;i++){int c=min(k,costcnt[i]);lb+=i*c;k-=c;}if(lb>maxloss)return false;
  holes|=uncovered&~unions;uncovered&=unions;
  if(pc(holes)>maxholes||pc(multi|holes)>Nbad||!uncovered)return false;
  // Positions no remaining center can affect have fixed exact multiplicity.
  U fixed=~unions;int exact[12]{};exact[0]=pc(fixed&~at[1]);for(int j=1;j<=jmax;j++)exact[j]=pc(fixed&at[j]&~(j==jmax?(U)0:at[j+1]));
  vector<int>ids2;ids2.reserve(ids.size());for(int i:ids){auto&p=profs[i];if(lb>11*M-p.u||pc(holes)>p.h[0]||pc(multi|holes)>p.D)continue;bool ok=true;for(int j=0;j<=jmax;j++)if(exact[j]>p.h[j]){ok=false;break;}if(ok)ids2.push_back(i);}if(ids2.empty())return false;
  int v=-1,deg=129;U candidates=0;for(U aa=uncovered;aa;aa&=aa-1){int j=first(aa);U cand=inv[j]&avail;int d=pc(cand);if(d<deg){v=j;deg=d;candidates=cand;if(d==1)break;}}
  assert(v>=0&&deg>0);
  pair<int,int>C[11];int csize=0;for(U aa=candidates;aa;aa&=aa-1){int c=first(aa);C[csize++]={pc(one[c]&~covered)-pc(once&cov[c]),c};}sort(C,C+csize,greater<pair<int,int>>());
  for(int i=0;i<csize;i++){int c=C[i].second;avail&=~bit(c);U a2[12];copy(at,at+12,a2);if(add(a2,c)&&dfs(avail,a2,holes,sel|bit(c),m+1,ids2))return true;if(abort)return false;}
  if(pc(holes)<maxholes&&pc(multi|holes)<Nbad&&dfs(avail,at,holes|bit(v),sel,m,ids2))return true;
  return false;
 }
 bool run(){genprof(M);if(profs.empty())return false;for(jmax=2;jmax<=11;jmax++){vector<int>ids;for(int i=0;i<(int)profs.size();i++)if(profs[i].j==jmax)ids.push_back(i);if(ids.empty())continue;for(int I=1;I<(1<<(int)off.size());I++){int j=0;U sel=0;for(int i=0;i<(int)off.size();i++)if(I>>i&1){j+=off[i].second;sel|=bit(off[i].first);}if(j!=jmax||pc(sel)>M)continue;U at[12]{};bool ok=true;for(U a=sel;a;a&=a-1)if(!add(at,first(a))){ok=false;break;}if(!ok||pc(at[2])>Nbad)continue;assert(at[jmax]&bit(0));roots++;if(dfs(all&~offmask,at,0,sel,pc(sel),ids))return true;if(abort)return false;}}return false;}
};
int main(int argc,char**argv){int C,r;cin>>C>>r;assert(r==7);int lo=atoi(argv[1]),hi=atoi(argv[2]),mlo=atoi(argv[3]),mhi=atoi(argv[4]);uint64_t lim=argc>5?strtoull(argv[5],0,10):0;for(int i=0;i<C;i++){vector<int>B(11);for(int&b:B)cin>>b;if(i<lo||i>=hi)continue;for(int m=mlo;m<=mhi;m++){Search s(B);s.M=m;s.limit=lim;auto t=chrono::steady_clock::now();bool ok=s.run();double sec=chrono::duration<double>(chrono::steady_clock::now()-t).count();cout<<i<<" m "<<m<<" "<<(ok?"FOUND":s.abort?"LIMIT":"EXCLUDE")<<" profiles "<<s.profs.size()<<" roots "<<s.roots<<" nodes "<<s.nodes<<" seconds "<<sec<<endl;if(ok){for(int x:s.witness)cout<<x<<" ";cout<<endl;return 0;}}}}
