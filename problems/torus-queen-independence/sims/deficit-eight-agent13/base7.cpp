#define main seven_main
#include "extension.cpp"
#undef main
// Generate all canonical seven-support extensions and check one-double quadratic lifts.
int main(int argc,char**argv){assert(argc==6);init();Basis b2(argv[1]);ifstream f(argv[2]);assert(f);int begin=atoi(argv[3]),end=atoi(argv[4]);ofstream out(argv[5]);assert(out);vector<array<int,7>>bases;array<int,7>A;while(f>>A[0]){for(int j=1;j<6;j++)assert(bool(f>>A[j]));A[6]=-1;bases.push_back(A);}assert(bases.size()==396803&&begin>=0&&end<=int(bases.size())&&begin<end);
 long long checked=0,exc=0,restr=0,bad=0;map<int,long long>hist;vector<int>baseundo,extundo,qundo;auto start=chrono::steady_clock::now();
 for(int ix=begin;ix<end;ix++){A=bases[ix];int pairs[7][7],scores[6]={};int counts[325]={};bool prefix=false;int basegroups=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int d=pr[A[i]][A[j]];pairs[i][j]=pairs[j][i]=d;scores[i]+=weight[d];scores[j]+=weight[d];}
  for(int b=0;b<125;b++){if(find(A.begin(),A.begin()+6,b)!=A.begin()+6)continue;int sc=0,w[6];for(int i=0;i<6;i++){int d=pr[A[i]][b];pairs[i][6]=pairs[6][i]=d;w[i]=weight[d];sc+=w[i];}bool canon=true;for(int i=0;i<6;i++)if(sc<scores[i]+w[i]){canon=false;break;}if(!canon)continue;A[6]=b;checked++;for(int a:A)out<<a<<' ';out<<'\n';
   if(!prefix){prefix=true;for(int i=0;i<6;i++)for(int l:line[A[i]])if(counts[l]++==0){basegroups++;for(int c=0;c<3;c++)b2.add(3*l+c,baseundo);}}
   int groups=basegroups;for(int l:line[b])if(counts[l]++==0){groups++;for(int c=0;c<3;c++)b2.add(3*l+c,extundo);}int df=3*groups-b2.rank-42;assert(df>=0);hist[df]++;b2.undo(extundo);
   if(df){exc++; // Use a separate basis to avoid discarding prefix elimination.
    static unique_ptr<Basis> bq; if(!bq)bq=make_unique<Basis>(argv[1]);
    for(int h=0;h<7;h++){restr++;bool used[325]={};int n=0;for(int i=0;i<7;i++)for(int l:line[A[i]])if(!used[l]&&(i==h||counts[l]>1)){used[l]=true;n++;for(int c=0;c<3;c++)bq->add(3*l+c,qundo);}int defect=3*n-bq->rank-6;assert(defect>=0);if(defect){bad++;printf("BAD %d %d %d",ix,h,defect);for(int a:A)printf(" %d",a);puts("");}bq->undo(qundo);}
   }
   for(int l:line[b])counts[l]--;
  }if(prefix)b2.undo(baseundo);if((ix-begin+1)%1000==0){fprintf(stderr,"range %d..%d/%d checked=%lld exc=%lld bad=%lld sec=%.2f\n",begin,ix+1,end,checked,exc,bad,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 }
 printf("DONE %d %d %lld %lld %lld %lld\n",begin,end,checked,exc,restr,bad);for(auto[h,c]:hist)printf("HIST %d %lld\n",h,c);
}
