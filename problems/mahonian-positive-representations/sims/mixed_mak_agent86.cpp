// Agent86: exhaustive integer enumeration of the combined MAK boundary class.
// g++ -std=c++17 -O3 mixed_mak_agent86.cpp -o /tmp/mixed-mak
// /tmp/mixed-mak [start end] (default: all 138776 orientation-zero tables).
// Histogram packing uses nonnegative counts < 8 (S4) and < 32 (S5).
// Digitwise dominance is checked before complement/subtraction, so no borrow.
#include <bits/stdc++.h>
using namespace std;
int mak(const vector<int>& p){int z=0,n=p.size();for(int i=0;i+1<n;i++)if(p[i]>p[i+1]){z++;for(int j=i+2;j<n;j++)z+=p[j]<p[i];for(int j=0;j<i;j++)z+=p[j]<p[i+1];}return z;}
int tri(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
struct Tab {array<int,3>x,z;int C,U,V;uint32_t h;};
// 0/1 orientation indexed by first/last order. g central desc bit.
int base[2][2][3][3];
int target[7]={1,3,5,6,5,3,1};uint32_t keyTarget;

array<int,4> code(int c,int u,int v,uint32_t h){return {c,u,v,(int)h};}
vector<Tab> enumerate(int g){vector<Tab> result;int X[3],Z[3];int b[2][3][3];memcpy(b,base[g],sizeof(b));int h[7];
 for(int s00=0;s00<=6;s00++)for(int s01=0;s01<=6;s01++)for(int s02=0;s02<=6;s02++)for(int s11=0;s11<=6;s11++)for(int s22=0;s22<=6;s22++){
  Z[0]=s00-b[0][0][0];Z[1]=s01-b[0][0][1];Z[2]=s02-b[0][0][2];X[0]=0;X[1]=s11-b[0][1][1]-Z[1];X[2]=s22-b[0][2][2]-Z[2];int s12=b[0][1][2]+X[1]+Z[2];if(s12<0||s12>6)continue;
  memset(h,0,sizeof(h));for(int s:{s00,s01,s02,s11,s22,s12})h[s]++;bool good=1;for(int s=0;s<=6;s++)if(h[s]>target[s])good=0;if(!good)continue;
  for(int t00=0;t00<=6;t00++){if(h[t00]>=target[t00])continue;int C=t00-b[1][0][0]-Z[0];h[t00]++;
   for(int t11=0;t11<=6;t11++){if(h[t11]>=target[t11])continue;int W=t11-b[1][1][1]-X[1]-Z[1]-C;int t22=b[1][2][2]+X[2]+Z[2]+C+2*W;if(t22<0||t22>6)continue;h[t11]++;if(h[t22]>=target[t22]){h[t11]--;continue;}h[t22]++;
    for(int t10=0;t10<=6;t10++){if(h[t10]>=target[t10])continue;int U=t10-b[1][1][0]-X[1]-Z[0]-C,V=W-U;int t20=b[1][2][0]+X[2]+Z[0]+C+2*U,t21=b[1][2][1]+X[2]+Z[1]+C+2*U+V;if(t20<0||t20>6||t21<0||t21>6)continue;h[t10]++;h[t20]++;h[t21]++;bool good=1;for(int s=0;s<=6;s++)if(h[s]>target[s])good=0;if(good){uint32_t k=0;for(int s=0;s<=6;s++)k|=(uint32_t)h[s]<<(3*s);result.push_back({{X[0],X[1],X[2]},{Z[0],Z[1],Z[2]},C,U,V,k});}h[t10]--;h[t20]--;h[t21]--;}
    h[t22]--;h[t11]--;
   }h[t00]--;
  }
 }
 return result;
}
struct Row {int M,g,i,h,j,e,a,b,x,y; vector<int> t;};
vector<Row> rows(int n){vector<Row> r;vector<int> p(n);iota(p.begin(),p.end(),0);do{Row z;z.M=mak(p);z.g=p[1]>p[2];z.h=p[n-3]>p[n-2];z.i=(p[1]<p[0])+(p[2]<p[0]);z.j=(p[n-3]<p[n-1])+(p[n-2]<p[n-1]);z.e=p[0]>p[n-1];z.a=z.b=0;for(int k=1;k<n-1;k++){z.a+=p[k]<p[0];z.b+=p[k]<p[n-1];}z.x=z.a-z.i;z.y=z.b-z.j;for(int k=1;k<n-3;k++)z.t.push_back(tri(p[k],p[k+1],p[k+2]));r.push_back(z);}while(next_permutation(p.begin(),p.end()));return r;}
vector<Row> r5,r6,r7,r8;
vector<int> hist(int n){vector<int> h={1};for(int i=1;i<=n;i++){vector<int> g(h.size()+i-1);for(int j=0;j<(int)h.size();j++)for(int k=0;k<i;k++)g[j+k]+=h[j];h=g;}return h;}
vector<int> h6=hist(6),h7=hist(7),h8=hist(8);int h5[11]={1,4,9,15,20,22,20,15,9,4,1};
uint64_t H5;
bool fits(uint64_t a,uint64_t b){for(int j=0;j<=10;j++)if(((a>>(5*j))&31)>((b>>(5*j))&31))return false;return true;}
struct Choice{int T;uint64_t h;};
uint64_t pairs=0,passedRange=0,triples=0,s5=0,s6=0,s7=0,s8=0;
int maxwidth[3]={};
int params[3],T[6]; const Tab *tabs[2];
int bestNorm=INT_MAX; array<int,24> best{};
array<int,24> pack(){array<int,24> z{};int j=0;for(int g=0;g<2;g++){for(int x:tabs[g]->x)z[j++]=x;for(int x:tabs[g]->z)z[j++]=x;}for(int x:{tabs[0]->C,tabs[0]->U,tabs[0]->V})z[j++]=x;for(int x:params)z[j++]=x;for(int x:T)z[j++]=x;assert(j==24);return z;}
void printvec(const array<int,24>&z){for(int x:z)cout<<x<<",";cout<<"\n";cout.flush();}
int eval(const Row&r,int n){int v=r.M+tabs[r.g]->x[r.i]+tabs[r.h]->z[r.j]+r.e*(tabs[0]->C+tabs[0]->U*r.a+tabs[0]->V*r.b)+params[0]*r.x+params[1]*r.y+params[2]*r.e*(n-4);for(int k:r.t)v+=T[k];return v;}
bool check(const vector<Row>&rs,const vector<int>&h,int n){vector<int> g=h;for(auto&r:rs){int v=eval(r,n);if(v<0||v>=(int)g.size()||--g[v]<0)return false;}return true;}
void emit(){s5++;if(!check(r6,h6,6)){auto z=pack();int norm=0;for(int x:z)norm+=abs(x);if(norm<bestNorm||(norm==bestNorm&&z<best)){bestNorm=norm;best=z;}return;}s6++;if(!check(r7,h7,7))return;s7++;if(!check(r8,h8,8))return;s8++;cout<<"S8 SURVIVOR: ";printvec(pack());}
void dfs(int k,const int*order,const vector<Choice>*choices,uint64_t remain){if(k==6){if(remain==0)emit();return;}int p=order[k];for(auto c:choices[p])if(fits(c.h,remain)){T[p]=c.T;dfs(k+1,order,choices,remain-c.h);}}
struct Diff{int a,b,d;};vector<Diff> diffs;
int cc[8][3],dx[8][8];
void extend(const Tab&a,const Tab&b){tabs[0]=&a;tabs[1]=&b;pairs++;
 int mn[6][8],mx[6][8];for(int p=0;p<6;p++)for(int c=0;c<8;c++){mn[p][c]=1000;mx[p][c]=-1000;}
 int vals[6][20],cats[6][20],idx[6]={};
 for(auto&r:r5){int p=r.t[0],c=r.x+2*r.y+4*r.e;int base=r.M+tabs[r.g]->x[r.i]+tabs[r.h]->z[r.j]+r.e*(a.C+a.U*r.a+a.V*r.b);mn[p][c]=min(mn[p][c],base);mx[p][c]=max(mx[p][c],base);int k=idx[p]++;vals[p][k]=base;cats[p][k]=c;}
 for(int p=0;p<6;p++)assert(idx[p]==20);
 int bound[27];fill(bound,bound+27,1000);
 for(int p=0;p<6;p++)for(int c=0;c<8;c++)if(mx[p][c]!=-1000)for(int e=0;e<8;e++)if(mn[p][e]!=1000){int k=dx[c][e];bound[k]=min(bound[k],10-mx[p][c]+mn[p][e]);}
 auto codeD=[](int a,int b,int d){return (a+1)*9+(b+1)*3+d+1;};
 for(int k:{4,10,12,14,16,22})assert(bound[k]!=1000);
 if(bound[13]<0)return;
 int l[3]={-bound[codeD(-1,0,0)],-bound[codeD(0,-1,0)],-bound[codeD(0,0,-1)]},u[3]={bound[codeD(1,0,0)],bound[codeD(0,1,0)],bound[codeD(0,0,1)]};
 for(int k=0;k<3;k++)if(l[k]>u[k])return;passedRange++;for(int k=0;k<3;k++)maxwidth[k]=max(maxwidth[k],u[k]-l[k]);
 for(int A=l[0];A<=u[0];A++)for(int B=l[1];B<=u[1];B++){
 int dlo=l[2],dhi=u[2];bool ok=true;for(int k=0;k<27;k++){if(bound[k]==1000)continue;auto f=diffs[k];int v=bound[k]-f.a*A-f.b*B;if(f.d==0&&v<0){ok=false;break;}if(f.d==1)dhi=min(dhi,v);if(f.d==-1)dlo=max(dlo,-v);}if(!ok)continue;
 for(int D=dlo;D<=dhi;D++){
 triples++;params[0]=A;params[1]=B;params[2]=D;int off[8];for(int c=0;c<8;c++)off[c]=A*cc[c][0]+B*cc[c][1]+D*cc[c][2];
 vector<Choice> ch[6];int order[6]={0,1,2,3,4,5};bool good=true;
 for(int p=0;p<6;p++){
 int low=1000,high=-1000;for(int c=0;c<8;c++)if(mn[p][c]!=1000){low=min(low,mn[p][c]+off[c]);high=max(high,mx[p][c]+off[c]);}if(high-low>10){good=false;break;}
 uint64_t h=0;for(int k=0;k<20;k++){int v=vals[p][k]+off[cats[p][k]]-low;h+=1ull<<(5*v);}for(int z=0;z<=10-(high-low);z++){uint64_t hh=h<<(5*z);if(fits(hh,H5))ch[p].push_back({z-low,hh});}if(ch[p].empty()){good=false;break;}}
 if(!good)continue;sort(order,order+6,[&](int p,int q){return ch[p].size()<ch[q].size();});dfs(0,order,ch,H5);
 }
 }
}
int main(int argc,char**argv){vector<int> p={0,1,2,3};do{int g=p[1]>p[2],e=p[0]>p[3],i=(p[1]<p[0])+(p[2]<p[0]),j=(p[1]<p[3])+(p[2]<p[3]);base[g][e][i][j]=mak(p);}while(next_permutation(p.begin(),p.end()));for(int s=0;s<=6;s++)keyTarget|=(uint32_t)target[s]<<(3*s);for(int s=0;s<=10;s++){H5|=(uint64_t)h5[s]<<(5*s);}
 for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int d=-1;d<=1;d++)diffs.push_back({a,b,d});for(int c=0;c<8;c++)for(int k=0;k<3;k++)cc[c][k]=(c>>k)&1;for(int c=0;c<8;c++)for(int d=0;d<8;d++)dx[c][d]=(cc[c][0]-cc[d][0]+1)*9+(cc[c][1]-cc[d][1]+1)*3+cc[c][2]-cc[d][2]+1;
 r5=rows(5);r6=rows(6);r7=rows(7);r8=rows(8);auto a=enumerate(0),b=enumerate(1);assert(a.size()==138776&&b.size()==138776);cerr<<"S4 group candidates "<<a.size()<<" "<<b.size()<<"\n";
 map<array<int,4>,vector<int>> mp;for(int i=0;i<(int)b.size();i++){auto&t=b[i];mp[code(t.C,t.U,t.V,t.h)].push_back(i);}int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):a.size();assert(0<=start&&start<=end&&end<=(int)a.size());auto begin=chrono::steady_clock::now();for(int i=start;i<end;i++){auto&t=a[i];auto it=mp.find(code(t.C,t.U,t.V,keyTarget-t.h));if(it!=mp.end())for(int j:it->second)extend(t,b[j]);if(i%5000==0)cerr<<i<<" pairs "<<pairs<<" range "<<passedRange<<" triples "<<triples<<" S5 "<<s5<<" S6 "<<s6<<" S7 "<<s7<<" S8 "<<s8<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";}
 if(bestNorm<INT_MAX){cout<<"S5 WITNESS norm "<<bestNorm<<": ";printvec(best);}
 cerr<<"FINAL pairs "<<pairs<<" range "<<passedRange<<" triples "<<triples<<" S5 "<<s5<<" S6 "<<s6<<" S7 "<<s7<<" S8 "<<s8<<" widths "<<maxwidth[0]<<","<<maxwidth[1]<<","<<maxwidth[2]<<"\n";
}
