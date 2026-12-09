#define main old_main
#include "binary_fiber10_zero0_four5_agent8.cpp"
#undef main

#include <numeric>
using P5=std::array<int,5>;
P5 canon5(P5 p){P5 best={N,N,N,N,N};for(int t:p)for(int m=1,k=0;k<10;k++,m=2*m%N){P5 q;for(int j=0;j<5;j++)q[j]=mod((p[j]-t)*m);std::sort(q.begin(),q.end());best=std::min(best,q);}return best;}
std::vector<P5> patterns5(bool same){std::vector<P5> out;for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){P5 p={0,a,b,c,d};std::array<int,3> cc={};for(int x:p)cc[x%3]++;std::sort(cc.begin(),cc.end());if(cc!=std::array<int,3>{0,0,5}&&(same||cc!=std::array<int,3>{0,2,3}))continue;if(canon5(p)==p)out.push_back(p);}return out;}

std::vector<U> lowlist(int maxw,bool rep){std::vector<U> a;for(int w=5;w<=maxw;w++){auto& b=rep?reps[w]:bywt[w];a.insert(a.end(),b.begin(),b.end());}return a;}
struct Stats{W lookups=0,matches=0,passed=0;};
Stats scan5(P5 p,int maxw,int alo=0,int ahi=-1,int lim5=3){
  Pos p4={p[0],p[1],p[2],p[3]};int q=p[4];Interp r=interpolate(p4);
  auto A=lowlist(maxw,true),B=lowlist(maxw,false);int L=B.size();assert(L<=4096);
  if(ahi<0)ahi=A.size();assert(0<=alo&&alo<ahi&&ahi<=int(A.size()));
  Data a,b,c,d;a.init(r,0,A);b.init(r,1,B);c.init(r,2,B);d.init(r,3,B);
  // Index the complete ordered third/fourth anchor pairs by their XOR at q.
  std::vector<U> offs(NT+1),ix(W(L)*L);
  for(int k=0;k<L;k++)for(int s=0;s<L;s++)offs[(c.v[k][q]^d.v[s][q])+1]++;
  for(int z=0;z<NT;z++)offs[z+1]+=offs[z];assert(offs[NT]==W(L)*L);
  auto cur=offs;for(int k=0;k<L;k++)for(int s=0;s<L;s++){U val=c.v[k][q]^d.v[s][q];ix[cur[val]++]=U(k<<12)|U(s);}
  for(int z=0;z<NT;z++)assert(cur[z]==offs[z+1]);
  int rem[N],nr=0;for(int i=0;i<N;i++)if(std::find(p.begin(),p.end(),i)==p.end())rem[nr++]=i;assert(nr==28);
  auto t=std::chrono::steady_clock::now();
  W lookups=0,matches=0,passed=0;
  const int allowed=target-33*6+lim5;
#pragma omp parallel for schedule(dynamic,1) reduction(+:lookups,matches,passed)
  for(int ii=alo;ii<ahi;ii++){
    U v[N];int ca=wt[A[ii]];for(int j=0;j<L;j++){
      int cb=wt[B[j]],n5ab=(ca==5)+(cb==5),costab=std::max(ca-6,0)+std::max(cb-6,0);
      U ab=a.v[ii][q]^b.v[j][q];for(int l=0;l<nr;l++)v[l]=a.v[ii][rem[l]]^b.v[j][rem[l]];
      for(U e:B){
        U key=ab^e;U lo=offs[key],hi=offs[key+1];lookups++;matches+=hi-lo;
        int ce=wt[e],n5abe=n5ab+(ce==5),costabe=costab+std::max(ce-6,0);
        for(U idx=lo;idx<hi;idx++){
          U pair=ix[idx];int k=pair>>12,s=pair&4095;
          int cc=wt[B[k]],cd=wt[B[s]];
          int n5=n5abe+(cc==5)+(cd==5);if(n5>lim5)continue;
          int wsum=0;bool ok=true;
          if(maxw==6){
            int x=costabe+std::max(cc-6,0)+std::max(cd-6,0);
            for(int l=0;l<nr;l++){
              int w=wt[v[l]^c.v[k][rem[l]]^d.v[s][rem[l]]];
              if(w==0){ok=false;break;}
              if(w==5){if(++n5>lim5){ok=false;break;}}
              else{x+=w-6;if(x>allowed){ok=false;break;}}
            }
            wsum=198+x-n5;
          }else{
            // Case B: r=# blocks of weight <=6 is <=8.  Relative to baseline 7,
            // total positive excess is at most 240-231+r+n5 <=20.
            int r6=(ca<=6)+(cb<=6)+(cc<=6)+(cd<=6)+(ce<=6),x=0;
            for(int l=0;l<nr;l++){
              int w=wt[v[l]^c.v[k][rem[l]]^d.v[s][rem[l]]];
              if(w==0){ok=false;break;}
              if(w<=6){if(++r6>8){ok=false;break;}if(w==5&&++n5>lim5){ok=false;break;}}
              else{x+=w-7;if(x>target-231+8+lim5){ok=false;break;}}
            }
            wsum=231+x-r6-n5;
          }
          if(ok&&wsum<=target){passed++;relhits++;check(r,{A[ii],B[j],B[k],B[s]},wsum);}
        }
      }
    }
  }
  assert(lookups==W(ahi-alo)*L*L);
  std::cout<<" p=";for(int z:p)std::cout<<z<<",";std::cout<<" maxw="<<maxw<<" range="<<alo<<":"<<ahi<<" keys="<<lookups<<" matches="<<matches<<" relaxed="<<passed<<" hits_total="<<hits<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";std::cout.flush();
  return {lookups,matches,passed};
}
int main(int argc,char**argv){assert(argc==4||argc==6);int maxw=atoi(argv[1]);assert(maxw==6||maxw==7);initfield();initouter();initlocal();initc();auto ps=patterns5(maxw==7);assert(ps.size()==(maxw==6?171:6));int lo=atoi(argv[2]),hi=atoi(argv[3]);assert(0<=lo&&lo<hi&&hi<=int(ps.size()));Stats total;for(int i=lo;i<hi;i++){std::cout<<"orbit="<<i;std::cout.flush();auto r=scan5(ps[i],maxw,argc==6?atoi(argv[4]):0,argc==6?atoi(argv[5]):-1);total.lookups+=r.lookups;total.matches+=r.matches;total.passed+=r.passed;}
  std::cout<<"COMPLETE orbits="<<lo<<":"<<hi<<" maxw="<<maxw<<" keys="<<total.lookups<<" matches="<<total.matches<<" relaxed="<<total.passed<<" hits="<<hits<<" best="<<best<<"\n";
}
