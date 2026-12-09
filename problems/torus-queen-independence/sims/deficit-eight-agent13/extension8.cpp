#define main seven_main
#include "extension.cpp"
#undef main
// A canonical extension of a canonical seven-support extension of a six-orbit rep.
struct G8{int e,a,l,mask;};
int repeated8(const array<int,8>& A,int pairs[8][8],G8 g[28]){int n=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){int e=qdir[pairs[i][j]];if(e<0)continue;int l=line[A[i]][e];assert(l==line[A[j]][e]);bool found=false;for(int k=0;k<n;k++)if(g[k].l==l){g[k].mask|=(1<<i)|(1<<j);found=true;break;}if(!found)g[n++]={e,A[i],l,(1<<i)|(1<<j)};}return n;}
int peel8(G8 g[28],int n,int active,int degree){while(active){int remove=0;for(int i=0;i<n;i++)if(active>>i&1){auto a=g[i];uint32_t same=0;int present[25]={};for(int j=0;j<n;j++)if(i!=j&&(active>>j&1)){auto b=g[j];if(a.e==b.e){assert(a.a!=b.a);same|=pmask[pr[a.a][b.a]]&dhmask[a.e];}else{int h=pairH[a.e][b.e];if(plane[a.a][h]==plane[b.a][h])present[h]|=1<<b.e;}}
 uint32_t mask=dhmask[a.e]&~same;int zeros=0;while(mask){int h=__builtin_ctz(mask);mask&=mask-1;if(hd[h]&~(present[h]|(1<<a.e)))zeros++;}if(zeros>=degree+1)remove|=1<<i;}
 if(!remove)break;active&=~remove;}return active;}
bool hit8(G8 g[28],int n,int heavy,int threshold,int nz=0){for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){int keep=(1<<i)|(1<<j);if(heavy&~keep)continue;bool good=true;for(int k=0;k<n;k++)if(!(g[k].mask&keep)&&(__builtin_popcount(g[k].mask)>=threshold||(nz>>k&1))){good=false;break;}if(good)return true;}return false;}
int test_rank(Basis& B,G8 g[28],int n,int active,int degree){vector<int> undo;int c=0;for(int i=0;i<n;i++)if(active>>i&1){c++;for(int j=0;j<=degree;j++)B.add((degree+1)*g[i].l+j,undo);}int df=(degree+1)*c-B.rank;B.undo(undo);assert(df>=0);return df;}
int main(int argc,char**argv){assert(argc==7);init();Basis b1(argv[1]),b2(argv[2]),b3(argv[3]);ifstream f(argv[4]);assert(f);long long begin=atoll(argv[5]),end=atoll(argv[6]);assert(begin>=0&&(end<0||begin<end));array<int,8>A,cur;cur.fill(-1);int counts[325]={},groups=0;vector<int> undos[8];long long ix=-1,checked=0,bad1=0,hard2=0,bad2=0,hard3=0,hard3rank=0,bad3=0,unhit=0;map<int,long long> df1,df2,df3;auto start=chrono::steady_clock::now();
 while(f>>A[0]){for(int j=1;j<7;j++)assert(bool(f>>A[j]));ix++;if(ix<begin)continue;if(end>=0&&ix>=end)break;int pairs[8][8],scores[7]={};for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){int d=pr[A[i]][A[j]];pairs[i][j]=pairs[j][i]=d;scores[i]+=weight[d];scores[j]+=weight[d];}
  int t=0;while(t<7&&cur[t]==A[t])t++;for(int j=6;j>=t;j--)if(cur[j]>=0){b1.undo(undos[j]);for(int l:line[cur[j]])if(--counts[l]==0)groups--;cur[j]=-1;}for(int j=t;j<7;j++){cur[j]=A[j];for(int l:line[A[j]])if(counts[l]++==0){groups++;b1.add(2*l,undos[j]);b1.add(2*l+1,undos[j]);}}assert(2*groups-b1.rank==21);
  for(int b=0;b<125;b++){if(find(A.begin(),A.begin()+7,b)!=A.begin()+7)continue;int sc=0,w[7];for(int i=0;i<7;i++){int d=pr[A[i]][b];pairs[i][7]=pairs[7][i]=d;w[i]=weight[d];sc+=w[i];}bool canon=true;for(int i=0;i<7;i++)if(sc<scores[i]+w[i]){canon=false;break;}if(!canon)continue;A[7]=b;checked++;
   int ng=groups;for(int l:line[b])if(!counts[l]){ng++;b1.add(2*l,undos[7]);b1.add(2*l+1,undos[7]);}int df=2*ng-b1.rank-24;assert(df>=0);b1.undo(undos[7]);df1[df]++;if(df){bad1++;printf("BAD1 %lld %d",ix,df);for(int a:A)printf(" %d",a);puts("");continue;}
   G8 g[28];int n=repeated8(A,pairs,g);int rest=peel8(g,n,(1<<n)-1,2);if(rest){hard2++;df=test_rank(b2,g,n,rest,2);df2[df]++;if(df){bad2++;printf("BAD2 %lld %d",ix,df);for(int a:A)printf(" %d",a);puts("");continue;}}
   if(hit8(g,n,0,3))continue;unhit++;int active=0;for(int i=0;i<n;i++)if(__builtin_popcount(g[i].mask)>=3)active|=1<<i;hard3++;rest=peel8(g,n,active,3);df=0;int nz=0;if(rest){hard3rank++;df=test_rank(b3,g,n,rest,3);df3[df]++;if(df)for(int i=0;i<n;i++)if(rest>>i&1)if(test_rank(b3,g,n,rest&~(1<<i),3)<df)nz|=1<<i;}if(!hit8(g,n,0,4,nz)){bad3++;printf("BAD3 %lld %d",ix,df);for(int a:A)printf(" %d",a);puts("");}
  }
  if((ix-begin+1)%10000==0){fprintf(stderr,"range %lld..%lld/%lld checked=%lld bad1=%lld hard2=%lld bad2=%lld hard3=%lld bad3=%lld sec=%.2f\n",begin,ix+1,end,checked,bad1,hard2,bad2,hard3,bad3,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 }
 if(end<0)end=ix+1;else assert(ix>=end-1);
 printf("DONE %lld %lld %lld %lld %lld %lld %lld %lld %lld\n",begin,end,checked,bad1,hard2,bad2,hard3,hard3rank,bad3);for(auto[h,c]:df1)printf("HIST1 %d %lld\n",h,c);for(auto[h,c]:df2)printf("HIST2 %d %lld\n",h,c);for(auto[h,c]:df3)printf("HIST3 %d %lld\n",h,c);
}
