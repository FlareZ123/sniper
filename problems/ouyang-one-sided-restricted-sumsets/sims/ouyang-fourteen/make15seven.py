from pathlib import Path
s=Path('wide15.cpp').read_text()
s=s.replace('assert(hi->second>=8);','assert(hi->second>=7);')
start=s.index('void seedpairs(')
end=s.index('int main(',start)
s=s[:start]+'''// If the maximal direction contains no triple and w>=7, then
// w=7 and there are seven length-two runs and one singleton.
// Translate the start of one pair to zero, then enumerate ordered
// remaining runs with at least one omitted point between runs.
void seedseven(int k,int last,int pairs,int singles){
 nNodes++;freeNodes++;
 if(requiredRepeat(r)>7)return;
 for(int i=0;i<r;i++)if(dc[shapeDs[i]]>7)return;
 if(k==N){assert(pairs==7&&singles==1&&dc[1]==7);visit();return;}
 for(int t=last+2;t<p-1;t++){
  if(pairs<7&&t+1<p-1&&addpoint(k,t,false)){
   if(addpoint(k+1,t+1,false)){seedseven(k+2,t+1,pairs+1,singles);poppoint(k+1);}poppoint(k);
  }
  if(singles==0&&addpoint(k,t,false)){seedseven(k+1,t,pairs,1);poppoint(k);}
 }
}
''' +s[end:]
s=s.replace('/* w>=8>floor(15/2) forces a triple in the maximal direction. */','''if(requiredRepeat(0)<=7){fill(have,have+p,false);fill(dc,dc+p,0);r=0;assert(addpoint(0,0,false)&&addpoint(1,1,false));seedseven(2,1,1,0);}''')
Path('wide15seven.cpp').write_text(s)
