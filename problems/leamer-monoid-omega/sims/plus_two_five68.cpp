#define main plus_one_main
#include "plus_one_ratio68.cpp"
#undef main
// Exact proposed denominator-five, numerator +2 formulas (a=0 included).
// The literal run() enumerates generator membership, progressions, additive atoms, and length bitsets.
int main(int argc,char**argv){
 int Gmax=argc>1?atoi(argv[1]):2,Amax=argc>2?atoi(argv[2]):1,Tmax=argc>3?atoi(argv[3]):18;
 int onlyA=argc>4?atoi(argv[4]):-1,onlyRev=argc>5?atoi(argv[5]):-1,onlyU=argc>6?atoi(argv[6]):-1;
 long long profiles=0,cells=0,small=0,reverse=0,muexc=0,gexc=0,cexc=0;
 for(int g=1;g<=Gmax;g++)for(int a=0;a<=Amax;a++){if(onlyA>=0&&a!=onlyA)continue;
  int k=5*g,d=(5*a+2)*g,D=5*a+2;
  for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
   if((onlyRev>=0&&rev!=onlyRev)||(onlyU>=0&&u!=onlyU))continue;
   int b=d+k*(u+rev);
   set<int> es{0,1,(g-1)/2,g/2,(g+1)/2,g-1,g,g+1,(3*g-1)/2,3*g/2,2*g-1,2*g,3*g,b-1};
   for(int T=2;T<=Tmax;T++)for(int E:es)if(E>=0&&E<b){
    int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
    if(m<=k||S<=0)continue;
    int r=T/5,t=T%5,mu,G,c;
    bool chi=S+E<=2*g,chi4=S+E<=3*g;
    mu=r+2+(t>=3)-(t==3&&chi);
    if(a){
     if(T<=3){G=1;c=3;}
     else if(T==4){G=2-int(chi4);c=4;}
     else{G=max(2,r+(t>=2)-(t==2&&chi));c=max(4,r+2+(t>=2));}
    }else{
     if(T==2||(T==3&&chi)){G=1;c=3;}
     else{G=max(2,r+(t>=1));c=G+2;}
    }
    int H=T+14;if(H>=63){cerr<<"height too large\n";return 2;}
    int X=M*((d*(T+4)+k-1)/k+4*a+7);
    // Include each explicit long-gap witness from the proof.
    for(int j=1;5*j+(a?2:1)<=T;j++){
     int B=0,q=0,v=5*j+2;
     if(a==0&&b==d){int qi=(M-b+k-1)/k;B=k*qi-(10*j+4)*g;q=qi+2;}
     else if(v<T){int lo=M-(v+1)*b;B=lo+(g-lo%k+k)%k;q=(B+d*v+k-1)/k+2*(a+1);}
     else if(v==T){B=(a?min(E,2*g):0);q=j*D+4*a+3;}
     else {q=2*j+3;}
     if(B>=0&&B<M)X=max(X,q*M+(rev?-B:B));
    }
    auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;small+=(a==0);reverse+=rev;muexc+=chi&&t==3;gexc+=(a&&((t==2&&chi&&T>=7)||(T==4&&chi4)));cexc+=(c>G+2);
    uint64_t want=(1ull<<(G+1))-2;
    if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL a="<<a<<" g="<<g<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<" c="<<c<<"\n";return 1;}
   }
  }
 }
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" small="<<small<<" reverse="<<reverse<<" mu_exceptions="<<muexc<<" gap_exceptions="<<gexc<<" catenary_separations="<<cexc<<"\n";
}
