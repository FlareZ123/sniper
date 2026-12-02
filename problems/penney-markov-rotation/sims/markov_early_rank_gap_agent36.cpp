// Exact rank-gap coverage, short labeled-walk DP, finite plateau boundary.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;using V=vector<int>;
V st(const V&a){V p(a.size());for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)a.size();j++)p[i]+=a[j]<a[i];return p;}
bool match(const V&a,int s,const V&b,int t,int l){for(int i=1;i<l;i++)for(int j=0;j<i;j++)if((a[s+i]<a[s+j])!=(b[t+i]<b[t+j]))return false;return true;}
I walks(const V&z,const V&w,int d){int m=z.size();assert((int)w.size()==m&&d>=0&&d<=m);if(!match(z,d,w,0,m-d))return 0;if(d==0)return 1;
 vector<V> left(m-d+1),right(m-d+1);V p(d),q(d);iota(p.begin(),p.end(),0);q=p;
 sort(p.begin(),p.end(),[&](int i,int j){return z[i]<z[j];});sort(q.begin(),q.end(),[&](int i,int j){return w[m-d+i]<w[m-d+j];});
 for(int i:p){int g=0;for(int j=d;j<m;j++)g+=z[j]<z[i];left[g].push_back(i);}
 for(int i:q){int g=0;for(int j=0;j<m-d;j++)g+=w[j]<w[m-d+i];right[g].push_back(i);}
 I out=1;for(int g=0;g<=m-d;g++){auto&x=left[g];auto&y=right[g];I sum[12][12]={};assert(x.size()<12&&y.size()<12);for(int i=0;i<(int)x.size();i++)for(int j=0;j<(int)y.size();j++){I v=x[i]>=y[j]?1+sum[i][j]:0;sum[i+1][j+1]=sum[i][j+1]+sum[i+1][j]-sum[i][j]+v;}out*=1+sum[x.size()][y.size()];}return out;
}
struct R{I n,d;};bool lessR(R a,R b){return (__int128)a.n*b.d<(__int128)b.n*a.d;}
R reduceR(I a,I b){I g=gcd(a,b);return {a/g,b/g};}
R best(const V&a,int T){int k=a.size(),m=k-1;V u=st(V(a.begin(),a.end()-1)),v=st(V(a.begin()+1,a.end()));R best={-1,1};
 vector<I> av(T),au(T);for(int d=0;d<T;d++){av[d]=walks(v,u,d);au[d]=walks(u,u,d);}
 for(int r=0;r<m;r++){V x={r};for(int i=0;i<m-1;i++){int p=0;for(int j=0;j<m-1;j++)p+=a[j]<a[i];x.push_back(p+(p>=r));}if(x==u&&u==v)continue;
  vector<I> bv(T),bu(T),A(T+1),B(T+1);A[0]=B[0]=1;I pow=1;
  for(int d=0;d<T;d++){bv[d]=walks(v,x,d);bu[d]=walks(u,x,d);}
  for(int t=1;t<=T;t++){pow*=k;A[t]=B[t]=pow;for(int d=0;d<t;d++){int s=t-1-d;A[t]-=A[s]*av[d]+B[s]*au[d];B[t]-=A[s]*bv[d]+B[s]*bu[d];}assert(A[t]>0&&B[t]>0);}
  R z={B[T]-A[T],B[T]+A[T]};if(lessR(best,z))best=z;
 }return reduceR(best.n,best.d);
}
void count_paths(const V&z,int k,int d,int D,const vector<V>&targets,vector<vector<I>>&counts){
 for(int j=0;j<(int)targets.size();j++)if(z==targets[j])counts[d][j]++;
 if(d==D)return;
 int m=z.size();for(int r=0;r<k;r++){V w;w.reserve(m);for(int i=1;i<m;i++)w.push_back(z[i]+(z[i]>=r));w.push_back(r);int removed=z[0]+(z[0]>=r);for(int &x:w)x-=x>removed;count_paths(w,k,d+1,D,targets,counts);}
}
void independent_witness(){
 V a={2,3,0,1,8,7,9,4,5,6};int k=10,T=7;V u=st(V(a.begin(),a.end()-1)),v=st(V(a.begin()+1,a.end()));vector<V>targets={u},bs;
 for(int r=0;r<k;r++){V b={r};for(int z:u)b.push_back(z+(z>=r));bs.push_back(b);targets.push_back(st(V(b.begin(),b.end()-1)));}
 vector<vector<I>>Cu(T,vector<I>(k+1)),Cv=Cu;count_paths(u,k,0,T-1,targets,Cu);count_paths(v,k,0,T-1,targets,Cv);
 for(int d=0;d<T;d++)for(int j=0;j<=k;j++){assert(Cu[d][j]==walks(u,targets[j],d));assert(Cv[d][j]==walks(v,targets[j],d));}
 const vector<R> expected={{249998,4749993},{499969,9499959},{249971,4749966},{1111,21111},{499999,9499989},{499993,9499983},{499993,9499983},{99995,1899993},{499951,9499941},{499921,9499911}};
 for(int r=0;r<k;r++){vector<I>A(T+1),B(T+1);A[0]=B[0]=1;I pow=1;for(int t=1;t<=T;t++){pow*=k;A[t]=B[t]=pow;for(int d=0;d<t;d++){int s=t-1-d;A[t]-=A[s]*Cv[d][0]+B[s]*Cu[d][0];B[t]-=A[s]*Cv[d][r+1]+B[s]*Cu[d][r+1];}}
  R z=reduceR(B[T]-A[T],B[T]+A[T]);assert(z.n==expected[r].n&&z.d==expected[r].d);assert(lessR(z,{1,19}));
  if(r!=4)assert(lessR(z,expected[4]));else {assert(A[T]==8999990&&B[T]==9999988);assert(bs[r]==V({4,2,3,0,1,8,7,9,5,6}));}
 }
 cout<<"independent direct walk enumeration PASS, all ten replies below 1/19\n";
}
int main(int argc,char**argv){assert(argc==2);int k=stoi(argv[1]);assert(k>=4 && k<=10);int m=k-1;V a(k);iota(a.begin(),a.end(),0);
 int horizon=(k==4?2:k-3);uint64_t N=0;vector<uint64_t> bad(m,0),minimizers(m,0);R smallest={1,1};V smallestA;uint64_t exceptional=0,strict=0,equal=0,below=0;
 const V counter={2,3,0,1,8,7,9,4,5,6};V complement=counter;for(int&z:complement)z=9-z;
 do{
  ++N;V rank(k,-1);int c=0;for(int z=0;z<k;++z)if(z!=a[k-1]&&z!=a[k-2])rank[z]=c++;
  unsigned mask=0,all=(1u<<m)-1;
  bool positive=is_sorted(a.begin(),a.end())||is_sorted(a.rbegin(),a.rend());
  for(int d=0;d<=m-2;++d){int j=m-d-1;
   if(!positive)++minimizers[d];
   for(int end:{m,k}){int s=end-j;if(!match(a,0,a,s,j))continue;
    positive=true;
    int lo=0,hi=m-1;for(int i=0;i<j;++i)if(a[s+i]<a[s-1])lo=max(lo,rank[a[i]]+1);else hi=min(hi,rank[a[i]]);
    assert(lo<=hi);mask|=((1u<<(hi+1))-1)^((1u<<lo)-1);
   }
   if(mask==all){++bad[d];
    if(d==horizon-1){++exceptional;R z=best(a,horizon);R base={1,2*k-1};if(lessR(z,base)){++below;assert(k==10&&(a==counter||a==complement));}else if(lessR(base,z))++strict;else ++equal;if(lessR(z,smallest)){smallest=z;smallestA=a;}}
   }
  }
 }while(next_permutation(a.begin(),a.end()));
 uint64_t fac=1;for(int i=1;i<=k;++i)fac*=i;assert(N==fac);
 const vector<vector<uint64_t>> eb={{0,16},{0,0,80},{0,0,0,480},{0,0,0,0,3396},{0,0,0,0,0,27216},{0,0,0,0,0,156,245454},{0,0,0,0,0,0,1680,2455320}};
 const vector<vector<uint64_t>> em={{22,6},{118,98,20},{718,694,518,94},{5038,5010,4778,3352,630},{40318,40286,39990,37320,26334,4808},{362878,362842,362474,358808,331218,233616,42840},{3628798,3628758,3628310,3623420,3573862,3304890,2327908,424674}};
 assert(vector<uint64_t>(bad.begin(),bad.end()-1)==eb[k-4]);assert(vector<uint64_t>(minimizers.begin(),minimizers.end()-1)==em[k-4]);
 cout<<"k="<<k<<" N="<<N<<" bad by t=1.."<<m-1<<":";for(int d=0;d<=m-2;++d)cout<<" "<<bad[d];cout<<"; no-positive counts:";for(int d=0;d<=m-2;++d)cout<<" "<<minimizers[d];cout<<"\n";
 cout<<"boundary t="<<horizon<<" exceptional="<<exceptional<<" strict="<<strict<<" equal="<<equal<<" below="<<below<<" smallest="<<smallest.n<<"/"<<smallest.d<<"\n";
 assert(exceptional==bad[horizon-1]&&equal==0&&below==(k==10?2:0)&&strict==exceptional-below);
 if(k==4)assert(smallest.n==2&&smallest.d==13);
 if(k==9)assert(smallest.n==19685&&smallest.d==334607);
 if(k==10){assert(smallest.n==499999&&smallest.d==9499989);independent_witness();}
 const vector<V> witnesses={{3,0,2,1,4},{1,4,5,0,3,2},{2,5,6,4,3,0,1},{6,7,1,5,0,2,4,3},{7,8,0,2,6,5,3,1,4},{5,9,1,6,3,4,0,2,8,7}};
 const vector<R> wr={{4,37},{71,789},{2397,31201},{10921,163829},{88573,1505748},{2499997,47499975}};
 if(k>=5){R z=best(witnesses[k-5],k-2);assert(z.n==wr[k-5].n&&z.d==wr[k-5].d&&lessR(z,{1,2*k-1}));cout<<"strictly below at t="<<k-2<<": "<<z.n<<"/"<<z.d<<"\n";}
}
