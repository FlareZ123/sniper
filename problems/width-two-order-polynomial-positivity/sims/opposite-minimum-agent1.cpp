// Exact census of strictly overlapping opposite two-generator boards.
// g++ -O3 -march=native -fopenmp -std=c++17 opposite-minimum-agent1.cpp -o census
// OMP_NUM_THREADS=4 ./census 81 43
#include <bits/stdc++.h>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using U=uint64_t; using I=__int128_t; using UI=__uint128_t;
using Big=boost::multiprecision::int256_t; using UBig=boost::multiprecision::uint256_t;
const int NMAX=81, D=84;
I W[D][D],Den[D]; UI C[D][D];
I gcd128(I a,I b){while(b){I c=a%b;a=b;b=c;}return a;}
string str(I x){if(!x)return "0";bool s=x<0;if(s)x=-x;string a;while(x){a+=char('0'+x%10);x/=10;}if(s)a+='-';reverse(a.begin(),a.end());return a;}
struct Record{uint64_t count=0,neg=0;Big min=0;int p=0,q=0,b=0,a=0,c=0,k=0;};
template<class R> struct DP{alignas(64) R z[D/2+1][D];};
// Add a row whose allowable columns form [lo,hi]. Only columns <=hi
// are represented; caller fills constant right plateau if later needed.
template<class R> inline void row(DP<R>& d,int i,int lo,int hi){
    const int K=min(i,hi);
    for(int s=K;s>=1;--s){
        R v=0; int j0=max(lo,s); // zero on earlier columns for s-1
        auto *a=d.z[s-1];auto *b=d.z[s];
        for(int j=j0;j<=hi;++j){v+=a[j-1];b[j]+=v;}
    }
}
template<class R> void run(int maxN,int minN,int nlo,int nhi){
    struct Task{int a,c,k;};vector<Task> tasks;
    for(int n=max(3,nlo);n<=min(nhi,maxN-4);n++)
      for(int a=1;a<n-1;a++)for(int c=a;c<n-a;c++){
        int k=n-a-c; if(k>=1 && !(a==1&&c==1))tasks.push_back({a,c,k});
      }
    vector<Record> all(D);int done=0;double start=omp_get_wtime();
    #pragma omp parallel
    {
    vector<Record> rec(D);
    DP<R> base{},mid{},cur{};
    #pragma omp for schedule(dynamic,1)
    for(size_t tid=0;tid<tasks.size();++tid){
        auto [a,c,k]=tasks[tid];int n=a+c+k,hi=n-c,maxm=maxN-n;
        for(int p=1;p<=maxm-3;p++){
            // p rows with all columns <=hi allowed.
            memset(&base,0,sizeof(base));
            for(int s=0;s<=min(p,hi);s++)for(int j=s;j<=hi;j++)base.z[s][j]=R(C[p][s]*C[j][s]);
            mid=base;
            // Middle rows have allowable columns a+1..hi.
            row(mid,p+1,a+1,hi);
            for(int b=1;p+b+2<=maxm;b++){
                int i=p+b+1;row(mid,i,a+1,hi);
                cur=mid;
                for(int s=0;s<=min(i,hi);s++)for(int j=hi+1;j<=n;j++)cur.z[s][j]=cur.z[s][hi];
                // q last rows have allowable columns a+1..n.
                for(int q=1;i+q<=maxm;q++){
                    int m=i+q,N=m+n;row(cur,m,a+1,n);
                    if(N<minN||(a==c&&p>q))continue;
                    Big score=0;
                    if(N<=78){
                        I small=0;
                        for(int s=0;s<=min(m,n);s++)small+=I(cur.z[s][n])*W[N][s];
                        score=small;
                    }else{
                        for(int s=0;s<=min(m,n);s++)score+=Big(cur.z[s][n])*Big(W[N][s]);
                    }
                    auto &v=rec[N]; ++v.count;
                    if(score<0){
                        ++v.neg;
                        if(score<v.min){v.min=score;v.p=p;v.q=q;v.b=b;v.a=a;v.c=c;v.k=k;}
                        #pragma omp critical
                        {cout<<"NEG N="<<N<<" p="<<p<<" q="<<q<<" B="<<b<<" A="<<a<<" C="<<c<<" k="<<k<<" score="<<score<<" denominator="<<str(Den[N])<<"\n";}
                    }
                }
            }
        }
        int doneNow;
        #pragma omp atomic capture
        doneNow=++done;
        if(tid%200==0){
            #pragma omp critical
            {fprintf(stderr,"task %zu/%zu done=%d elapsed=%.1fs\n",tid,tasks.size(),doneNow,omp_get_wtime()-start);fflush(stderr);}
        }
    }
    #pragma omp critical
    for(int N=minN;N<=maxN;N++){
      auto &d=all[N],&s=rec[N];d.count+=s.count;d.neg+=s.neg;
      if(s.min<d.min){uint64_t count=d.count,neg=d.neg;d=s;d.count=count;d.neg=neg;}
    }
    }
    for(int N=minN;N<=maxN;N++){
      auto &v=all[N];
      // Independent Burnside count when all column sizes are included.
      if(nlo<=3&&nhi>=maxN-4){
        UI total=C[N-2][5]-C[N-4][3],fixed=0;
        if(N<7)total=0;
        for(int a=2;2*a+4<=N-1;a++)for(int p=1;2*a+2*p+2<=N-1;p++)
          for(int b=1;2*a+2*p+b+1<=N-1;b++)++fixed;
        assert((total+fixed)%2==0&&UI(v.count)==(total+fixed)/2);
      }
      cout<<"N="<<N<<" count="<<v.count<<" negative="<<v.neg;
      if(v.neg)cout<<" min_score="<<v.min<<" denominator="<<str(Den[N])<<" p="<<v.p<<" q="<<v.q<<" B="<<v.b<<" A="<<v.a<<" C="<<v.c<<" k="<<v.k;
      cout<<'\n';
    }
    cerr<<"elapsed "<<omp_get_wtime()-start<<"s\n";
}
int main(int argc,char**argv){
 int maxN=argc>1?atoi(argv[1]):68,minN=argc>2?atoi(argv[2]):43,nlo=argc>3?atoi(argv[3]):3,nhi=argc>4?atoi(argv[4]):maxN;
 if(maxN>NMAX||minN<4||minN>maxN)return 2;
 for(int i=0;i<D;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 for(int N=4;N<=maxN;N++){
   I d=1;for(int s=0;s<=N/2;s++)d=d/gcd128(d,I(C[N-1][s]))*I(C[N-1][s]);Den[N]=d;
   // Check a conservative, exact arithmetic bound using balanced chain sizes.
   UBig upper=0; UI maxrook=0;
   for(int s=0;s<=N/2;s++){
     W[N][s]=(s%2?-1:1)*(d/I(C[N-1][s]));
     UI r=C[N/2][s]*C[N-N/2][s],w=UI(W[N][s]<0?-W[N][s]:W[N][s]);
     upper+=UBig(r)*UBig(w);maxrook=max(maxrook,r);
   }
   if(upper>=(UBig(1)<<(N<=78?127:191))){cerr<<"score bound overflow "<<N<<endl;return 3;}
   if(maxN<=68&&maxrook>numeric_limits<U>::max()){cerr<<"u64 overflow "<<N<<endl;return 3;}
 }
 if(maxN<=68)run<U>(maxN,minN,nlo,nhi);else run<UI>(maxN,minN,nlo,nhi);
}
