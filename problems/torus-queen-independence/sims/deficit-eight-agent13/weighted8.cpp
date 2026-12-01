#define main seven_main
#include "extension.cpp"
#undef main
struct WG{int l,mask,mass;};
vector<WG> groups(const vector<int>& A,const vector<int>& w){int mask[325]={},mass[325]={};for(size_t i=0;i<A.size();i++)for(int l:line[A[i]]){mask[l]|=1<<i;mass[l]+=w[i];}vector<WG> v;for(int l=0;l<325;l++)if(mask[l])v.push_back({l,mask[l],mass[l]});return v;}
int nullity_of(Basis& B,const vector<WG>& v,int d,int heavy=0,int omit=-1){vector<int> undo;int ct=0;for(auto g:v)if(g.l!=omit&&(heavy==0||__builtin_popcount(g.mask)>1||(g.mask&heavy))){ct++;for(int c=0;c<d;c++)B.add(d*g.l+c,undo);}int ans=d*ct-B.rank;B.undo(undo);assert(ans>=0);return ans;}
bool pairworks(const vector<WG>& g,int k,int keepall,int maxmass,const vector<int>& notzero){for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){int keep=(1<<i)|(1<<j);if(keepall&~keep)continue;bool ok=true;for(auto h:g)if(!(h.mask&keep)&&(h.mass>maxmass||find(notzero.begin(),notzero.end(),h.l)!=notzero.end())){ok=false;break;}if(ok)return true;}return false;}
vector<vector<int>> partitions(int n,int k,int lo=1){if(k==0)return n==0?vector<vector<int>>{{}}:vector<vector<int>>{};vector<vector<int>>v;for(int i=lo;i*k<=n;i++)for(auto w:partitions(n-i,k-1,i)){w.insert(w.begin(),i);v.push_back(w);}return v;}
int main(int argc,char**argv){assert(argc==8);init();Basis b2(argv[1]),b3(argv[2]),b4(argv[3]),bq(argv[1]);int k=atoi(argv[4]);assert(k>=4&&k<=7);ifstream in(argv[5]);assert(in);long long begin=atoll(argv[6]),end=atoll(argv[7]),n=-1;vector<vector<int>>A;vector<int>a(k),cur(k,-1);if(k<7){while(in>>a[0]){for(int j=1;j<k;j++)assert(bool(in>>a[j]));A.push_back(a);}sort(A.begin(),A.end());if(end<0)end=A.size();assert(begin>=0&&end<=int(A.size())&&begin<end);}
 vector<vector<int>> profiles=partitions(8,k);long long supports=0,assignments=0,exc=0,restr=0,bad2=0,cubic=0,df3extra=0,bad3=0,quartic=0,df4extra=0,bad4=0;map<int,long long>hist;int counts[325]={},ng=0;vector<int> undo[7];auto start=chrono::steady_clock::now();
 while(true){n++;if(k==7){if(!(in>>a[0]))break;for(int j=1;j<k;j++)assert(bool(in>>a[j]));}else{if(n>=int(A.size()))break;a=A[n];}if(n<begin)continue;if(end>=0&&n>=end)break;supports++;
 int df=0;if(k<7){int t=0;while(t<k&&cur[t]==a[t])t++;for(int j=k-1;j>=t;j--)if(cur[j]>=0){b2.undo(undo[j]);for(int l:line[cur[j]])if(--counts[l]==0)ng--;cur[j]=-1;}for(int j=t;j<k;j++){cur[j]=a[j];for(int l:line[a[j]])if(counts[l]++==0){ng++;for(int c=0;c<3;c++)b2.add(3*l+c,undo[j]);}}df=3*ng-b2.rank-6*k;assert(df>=0);hist[df]++;if(df)exc++;}
 // Reuse group masks for all weight assignments (only the mass changes).
 vector<int> ones(k,1);auto g0=groups(a,ones);
 for(auto w:profiles)do{assignments++;int heavy=0,large=0;for(int i=0;i<k;i++){if(w[i]>1)heavy|=1<<i;if(w[i]>2)large|=1<<i;}
  auto g=g0;for(auto&h:g){h.mass=0;for(int mask=h.mask;mask;mask&=mask-1)h.mass+=w[__builtin_ctz(mask)];}
  if(df){restr++;int q=nullity_of(bq,g,3,heavy)-6*__builtin_popcount(heavy);assert(q>=0);if(q){bad2++;printf("BAD2 %lld %d",n,q);for(int x:a)printf(" %d",x);printf(" w");for(int x:w)printf(" %d",x);puts("");continue;}}
  if(pairworks(g,k,large,2,{}))continue;
  cubic++;vector<WG> r3;for(auto h:g)if(h.mass>=3)r3.push_back(h);int q3=nullity_of(b3,r3,4);assert(q3>=10*__builtin_popcount(large));if(q3>10*__builtin_popcount(large))df3extra++;
  vector<int>nz3;if(q3)for(auto h:r3)if(h.mass==3&&!(h.mask&large)&&nullity_of(b3,r3,4,0,h.l)<q3)nz3.push_back(h.l);
  if(pairworks(g,k,large,3,nz3))continue;
  if(q3||large){bad3++;printf("BAD3 %lld %d",n,q3);for(int x:a)printf(" %d",x);printf(" w");for(int x:w)printf(" %d",x);puts("");continue;}
  quartic++;vector<WG>r4;for(auto h:g)if(h.mass>=4)r4.push_back(h);int q4=nullity_of(b4,r4,5);if(q4)df4extra++;vector<int>nz4;if(q4)for(auto h:r4)if(h.mass==4&&nullity_of(b4,r4,5,0,h.l)<q4)nz4.push_back(h.l);
  if(pairworks(g,k,0,4,nz4))continue;bad4++;printf("BAD4 %lld %d",n,q4);for(int x:a)printf(" %d",x);printf(" w");for(int x:w)printf(" %d",x);puts("");
 }while(next_permutation(w.begin(),w.end()));
 if(supports%10000==0){fprintf(stderr,"range %lld..%lld/%lld assignments=%lld bad2=%lld cubic=%lld bad3=%lld quartic=%lld bad4=%lld sec=%.2f\n",begin,n+1,end,assignments,bad2,cubic,bad3,quartic,bad4,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 }
 if(end<0)end=n;else assert(n>=end-1);
 printf("DONE %d %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld\n",k,begin,end,supports,assignments,exc,restr,bad2,cubic,df3extra,bad3,quartic,df4extra,bad4);for(auto[h,c]:hist)printf("HIST %d %lld\n",h,c);
}
